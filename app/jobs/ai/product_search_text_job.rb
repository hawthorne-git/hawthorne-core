module Ai
  # writes a product's search text: the words shoppers might search to find it, as labeled lines (see KINDS for the
  # product types written for, and each one's fields), from its name, supplier, attrs, description and supplier main
  # image's visual description (see ImageVisualDescriptionJob), for a sample card, its pdf's summary (see
  # DocumentSummaryJob), and for a thread, its color, package and line (see THREAD_DETAILS). text only, so it's cheap to
  # write again. it's written again only when what it's written from changes (see search_text_source_digest; a thread's
  # line being edited changes it, so its threads are written again on the next run), or, when the model prompt updates
  # existing ones, when another model prompt wrote it. a product whose supplier main image or sample card pdf is still waiting for its description / summary
  # waits too (the description / summary being written queues it, see Image and Document). the model and instructions come
  # from the default AI model prompt of its kind's prompt type; each call is logged as an AiGeneration with its cost.
  # run without a product, it writes the next products in need
  class ProductSearchTextJob < HawthorneCore::ApplicationJob

    queue_as :low

    # a product type whose products get search text: prompt_type (the AI prompt type whose default model prompt writes
    # it), details (what Claude is given besides the name, supplier, description and main image, in order: an attr key
    # for a Select attr's option name, :finished_size, or a THREAD_DETAILS key), fields (the answer's fields, in order, with their search
    # text labels; the prompt explains each field)
    Kind = Data.define(:prompt_type, :details, :fields)

    # keyed by the ProductType id method's name (ex: sewing_kit => ProductType.sewing_kit_id)
    KINDS = {
      sewing_kit: Kind.new(
        prompt_type: 'Product / Sewing Kit / Search Text',
        details: ['project', :finished_size, 'difficulty'],
        fields: {
          'themes' => 'Themes',
          'motifs' => 'Motifs',
          'colors' => 'Colors',
          'style' => 'Style',
          'project' => 'Project',
          'fabric_lines' => 'Fabric lines',
          'designers' => 'Designers',
          'also_known_as' => 'Also known as'
        }.freeze
      ),
      sample_card: Kind.new(
        prompt_type: 'Product / Sample Card / Search Text',
        details: ['type'],
        fields: {
          'brands' => 'Brands',
          'product_lines' => 'Product lines',
          'materials' => 'Materials',
          'features' => 'Features',
          'uses' => 'Uses',
          'colors' => 'Colors',
          'also_known_as' => 'Also known as'
        }.freeze
      ),
      thread: Kind.new(
        prompt_type: 'Product / Thread / Search Text',
        details: [:thread_color, :thread_package, :thread_line],
        fields: {
          'brands' => 'Brands',
          'product_lines' => 'Product lines',
          'materials' => 'Materials',
          'features' => 'Features',
          'uses' => 'Uses',
          'colors' => 'Colors',
          'also_known_as' => 'Also known as'
        }.freeze
      )
    }.freeze

    # a thread's details read through its attrs' references, by detail => the Reference attr's key (a thread_colors /
    # thread_line_packages id); :thread_line is the package's line
    THREAD_DETAILS = {
      thread_color: 'thread_color',
      thread_package: 'thread_line_package',
      thread_line: 'thread_line_package'
    }.freeze

    EFFORT = :low

    # the most products written in one run without a product
    BATCH_SIZE = 100

    # the visual attrs (see ImageVisualDescriptionJob::SCHEMA) given with the image's description, with their labels
    VISUAL_FIELDS = {
      'colors' => 'colors',
      'palette' => 'palette',
      'motifs' => 'motifs',
      'patterns' => 'patterns',
      'themes' => 'themes',
      'style' => 'style',
      'visible_text' => 'text printed on it',
      'search_terms' => 'search terms'
    }.freeze

    # a sample card pdf's summary attrs (see DocumentSummaryJob::SCHEMA) given with its summary, with their labels
    # (shades are given as "number name", ex: "0001 White")
    PDF_FIELDS = {
      'brands' => 'brands',
      'product_lines' => 'product lines',
      'materials' => 'materials',
      'color_families' => 'color families',
      'shades' => 'shades',
      'search_terms' => 'search terms'
    }.freeze

    # the product types whose products get search text (and so are embedded, see ProductEmbeddingJob)
    def self.product_type_ids = KINDS.keys.map { |key| ProductType.public_send("#{key}_id") }

    # -----------------------------------------------------------------------------------------

    def perform(product_id: nil)
      @option_handles = option_handles
      @thread_colors = ThreadColor.all.index_by(&:thread_color_id)
      @thread_line_packages = ThreadLinePackage.includes(thread_line: { thread_line_uses: { thread_use: :parent_thread_use } })
                                               .index_by(&:thread_line_package_id)
      svc = Services::CaludeSvc.new
      written = 0

      KINDS.each do |key, kind|
        break if written >= BATCH_SIZE

        products = Product.active
                          .where(product_type_id: ProductType.public_send("#{key}_id"), update_search_text_with_ai: true)
                          .includes(:supplier, product_images: { image: :image_type }, product_documents: { document: :document_type })
                          .order(:product_id)
        products = products.where(product_id:) if product_id
        # a missing model prompt is only reported when there's a product of this kind to write
        next unless products.exists?

        model_prompt = model_prompt_for(kind)
        unless model_prompt
          CapturedException.log(location: 'Ai::ProductSearchTextJob', note: "no default model prompt found for #{kind.prompt_type}")
          next
        end

        schema = schema_for(kind)

        products.each do |product|
          break if written >= BATCH_SIZE
          next if waiting_for_image?(product) || waiting_for_pdf?(product)

          source = source_text(product, kind)
          digest = Digest::SHA256.hexdigest(source)
          next unless needs_writing?(product, digest, model_prompt)

          written += 1
          result = svc.json_answer(
            model_api: model_prompt.ai_model.api_handle,
            effort: EFFORT,
            max_tokens: model_prompt.max_tokens,
            instructions: model_prompt.ai_prompt.prompt,
            text: source,
            schema: schema
          )

          input_cost = (result[:input_tokens] / 1_000_000.0) * model_prompt.ai_model.input_price_per_mtok
          output_cost = (result[:output_tokens] / 1_000_000.0) * model_prompt.ai_model.output_price_per_mtok

          AiGeneration.create!(
            ai_model_prompt_id: model_prompt.ai_model_prompt_id,
            item_type: 'Product',
            item_id: product.product_id,
            input_tokens: result[:input_tokens],
            output_tokens: result[:output_tokens],
            input_cost: input_cost,
            output_cost: output_cost,
            total_cost: input_cost + output_cost,
            raw_response: result.except(:input_tokens, :output_tokens)
          )

          # saved again in case the product changed while Claude was asked (ex: the search text was edited by hand)
          product.reload
          next unless product.update_search_text_with_ai?

          # the version history shows this job wrote it
          PaperTrail.request(whodunnit: self.class.name, controller_info: { whodunnit_type: 'Job' }) do
            product.update!(
              search_text: search_text(result[:answer], kind),
              search_text_source_digest: digest,
              search_text_ai_model_prompt_id: model_prompt.ai_model_prompt_id
            )
          end

        rescue => e
          CapturedException.log(location: 'Ai::ProductSearchTextJob', note: { product_id: product.product_id }, e:)
        end
      end

      nil
    end

    # -----------------------------------------------------------------------------------------

    private

    # the kind's prompt type's default AI model prompt (nil when there isn't one)
    def model_prompt_for(kind)
      AiModelPrompt
        .joins(ai_prompt: :ai_prompt_type)
        .where(default_prompt: true, deleted: false)
        .where(ai_prompt_types: { handle: kind.prompt_type })
        .includes(:ai_model, :ai_prompt)
        .first
    end

    # the answer's shape: a list of words / phrases per field
    def schema_for(kind)
      {
        type: 'object',
        properties: kind.fields.keys.to_h { |field| [field.to_sym, { type: 'array', items: { type: 'string' } }] },
        required: kind.fields.keys,
        additionalProperties: false
      }
    end

    # whether the product's supplier main image is still waiting for its visual description (one that AI won't
    # describe, ex: its description was cleared by hand, doesn't hold the product up)
    def waiting_for_image?(product)
      image = product.supplier_main_image
      image.present? && image.visual_description.blank? && image.update_visual_description_with_ai?
    end

    # whether the product's sample card pdf is still waiting for its summary (one that AI won't summarize, ex: its
    # summary was cleared by hand, doesn't hold the product up)
    def waiting_for_pdf?(product)
      pdf = product.sample_card_pdf
      pdf.present? && pdf.summary.blank? && pdf.update_summary_with_ai?
    end

    # written when there's none yet, what it's written from changed, or the model prompt updates ones another wrote
    def needs_writing?(product, digest, model_prompt)
      product.search_text.blank? ||
        product.search_text_source_digest != digest ||
        (model_prompt.update_existing? && product.search_text_ai_model_prompt_id != model_prompt.ai_model_prompt_id)
    end

    # what Claude is given: the product's details as labeled lines (ones without a value left out)
    def source_text(product, kind)
      image = product.supplier_main_image
      visual = image&.visual_attrs || {}
      lines = [
        ['Name', product.handle],
        ['Supplier', product.supplier&.handle],
        *kind.details.flat_map { |detail| detail_lines(product, detail) },
        ['Description', product.description.to_s.squish.presence],
        ['Main image', image&.visual_description.to_s.squish.presence]
      ]
      lines += VISUAL_FIELDS.map { |field, label| ["Main image #{label}", Array(visual[field]).join(', ').presence] }
      pdf = product.sample_card_pdf
      if pdf
        pdf_attrs = pdf.summary_attrs || {}
        lines << ['Color card PDF', pdf.summary.to_s.squish.presence]
        lines += PDF_FIELDS.map { |field, label| ["Color card PDF #{label}", Array(pdf_attrs[field]).map { |value| pdf_value(value) }.compact_blank.join(', ').presence] }
      end
      lines.select { |_, value| value.present? }.map { |label, value| "#{label}: #{value}" }.join("\n")
    end

    # a pdf summary attr's value as text: a shade as "number name" (ex: "0001 White"), anything else as is
    def pdf_value(value)
      value.is_a?(Hash) ? [value['number'], value['name']].map { |part| part.to_s.squish }.compact_blank.join(' ') : value.to_s.squish
    end

    # a detail's labels and values (ex: [['Difficulty', 'Confident Beginner']]); a thread's line gives several
    def detail_lines(product, detail)
      case detail
      when :finished_size then [['Finished size', finished_size(product)]]
      when :thread_color then [['Color', thread_color(product)&.display_name]]
      when :thread_package then [['Package', thread_package_text(thread_package(product))]]
      when :thread_line then thread_line_lines(thread_package(product)&.thread_line)
      else [[detail.humanize, option_label(product, detail)]]
      end
    end

    # the thread's color (ex: 1100 Red Plum); nil when it isn't set
    def thread_color(product)
      id = product.attr_value(THREAD_DETAILS[:thread_color])
      @thread_colors[id.to_i] if id.present?
    end

    # the thread's line package (ex: 12wt Cotton Small Spool); nil when it isn't set
    def thread_package(product)
      id = product.attr_value(THREAD_DETAILS[:thread_package])
      @thread_line_packages[id.to_i] if id.present?
    end

    # the package's name and length (ex: Small Spool (50M / 54Y))
    def thread_package_text(package)
      return if package.nil?
      package.length_label ? "#{package.handle} (#{package.length_label})" : package.handle
    end

    # the line's details as labeled lines (ex: ['Thread line', '12wt Cotton'], ['Weight', '12 wt']); none without a line
    def thread_line_lines(line)
      return [] if line.nil?
      [
        ['Thread line', line.handle],
        ['Thread line description', line.description.to_s.squish.presence],
        ['Weight', ("#{line.weight} wt" if line.weight)],
        ['Ticket number', line.ticket_nbr],
        ['Tex', line.tex&.to_s('F')],
        ['Fiber', [line.fiber_variety, line.fiber&.titleize].compact.join(' ').presence],
        ['Construction', line.construction&.titleize],
        ['Finish', line.finish],
        ['Ply', line.ply],
        ['OEKO-TEX certified', ('yes' if line.oeko_tex_certified?)],
        ['Uses', thread_line_uses_text(line)]
      ]
    end

    # the line's active uses, by category then name, each with its rating when the brand rates it (ex: "Quilting - Hand
    # Quilting, Sewing (rated 3 of 3)")
    def thread_line_uses_text(line)
      line.thread_line_uses
          .reject { |line_use| line_use.thread_use.deleted? }
          .sort_by { |line_use| use_sort_key(line_use.thread_use) }
          .map { |line_use| [line_use.thread_use.display_name, ("(rated #{line_use.rating} of 3)" if line_use.rating)].compact.join(' ') }
          .join(', ')
          .presence
    end

    # a use's place in the list: its category's order, then its own (a category before its methods)
    def use_sort_key(use)
      parent = use.parent_thread_use
      parent ? [parent.order_nbr, parent.handle, 1, use.order_nbr, use.handle] : [use.order_nbr, use.handle, 0, 0, '']
    end

    # the answer as labeled lines, leaving out empty fields (ex: "Themes: autumn, fall")
    def search_text(answer, kind)
      kind.fields.filter_map do |field, label|
        values = Array(answer[field]).map { |value| value.to_s.squish }.compact_blank.uniq
        "#{label}: #{values.join(', ')}" if values.any?
      end.join("\n")
    end

    # a Select attr's option name (ex: 'confident_beginner' => 'Confident Beginner'), or the value humanized when it's
    # no longer an option; nil when it isn't set
    def option_label(product, key)
      value = product.attr_value(key)
      return if value.blank?
      @option_handles.dig(product.product_type_id, key, value) || value.to_s.humanize
    end

    # the width x length in inches (ex: 61" x 69"); nil without a width
    def finished_size(product)
      width, length = [product.attr_value('width'), product.attr_value('length')].map { |inches| inches_text(inches) }
      return if width.nil?
      length ? "#{width} x #{length}" : "#{width} wide"
    end

    def inches_text(inches)
      return unless inches.is_a?(Numeric)
      "#{(inches % 1).zero? ? inches.to_i : inches}\""
    end

    # the kinds' attrs' active options: product_type_id => { key => { value => handle } }
    def option_handles
      ProductTypeAttr.includes(:product_attr, :product_type_attr_options)
                     .where(product_type_id: self.class.product_type_ids)
                     .group_by(&:product_type_id)
                     .transform_values do |type_attrs|
                       type_attrs.to_h do |type_attr|
                         [type_attr.key, type_attr.product_type_attr_options.select(&:active?).to_h { |option| [option.value, option.handle] }]
                       end
                     end
    end

    # -----------------------------------------------------------------------------------------

  end
end
