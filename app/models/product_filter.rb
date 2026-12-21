# the type / quilt size / difficulty / fiber / thickness / supplier / thread line / package / price range / stock filters on a product
# listing page (see ProductFiltersComponent), applied to a scope of products. the thread line filter offers the lines of
# the selected suppliers, so it applies only while a supplier is selected; likewise the package filter offers the
# selected lines' packages, and narrows only the lines with a package selected. a search (see ProductSearch) narrows the products first, by
# keywords matched against their names / search text / descriptions in postgres (see products.search_vector), best
# matches first. the price filter is either price ranges or a custom min / max price, not both; likewise the quilt
# size filter is either quilt sizes or a custom min / max width and length, and the stock filter either in / out of
# stock or a minimum quantity in stock. prices are per shopper (sale / member prices), so they are filtered in ruby
# rather than in sql. the on sale filter (in the price range dropdown) goes with either
class ProductFilter

  # the price range options, by param value: [label, min (inclusive), max (exclusive)]
  PRICE_RANGES = {
    'under-75' => ['Under $75', nil, 75],
    '75-100' => ['$75 – $100', 75, 100],
    '100-150' => ['$100 – $150', 100, 150],
    '150-200' => ['$150 – $200', 150, 200],
    '200-up' => ['$200 & up', 200, nil]
  }.freeze

  # the quilt size options, by param value: [label, min width (inclusive), max width (exclusive)], in inches. grouped
  # by width (the shorter side), since that decides whether a quilt covers a bed
  QUILT_SIZES = {
    'baby-wall' => ['Baby & Wall', nil, 50],
    'lap-throw' => ['Lap & Throw', 50, 68],
    'twin-full' => ['Twin & Full', 68, 88],
    'queen-king' => ['Queen & King', 88, nil]
  }.freeze

  # the thread thickness options, by param value: [label, min tex (inclusive), max tex (exclusive)], grouped by the
  # thread line's tex (grams per 1000m, see thread_lines.tex), which compares across brands and fibers where weight and
  # ticket numbers don't (ex: Mettler's 40 is heavier than Aurifil's 40wt)
  THICKNESSES = {
    'extra-fine' => ['Extra Fine', nil, 20],
    'fine' => ['Fine', 20, 33],
    'medium' => ['Medium', 33, 50],
    'thick' => ['Thick', 50, nil]
  }.freeze

  # the stock options, by param value: label (see Product#in_stock?)
  STOCK_STATUSES = {
    'in-stock' => 'In Stock',
    'out-of-stock' => 'Out of Stock'
  }.freeze

  # the type whose products can be filtered by QUILT_SIZES
  QUILT_TYPE = 'quilt'

  # the sort options, by param value; the first is the default
  SORTS = {
    'name' => 'Name',
    'price-asc' => 'Price: Low to High',
    'price-desc' => 'Price: High to Low'
  }.freeze

  # the sort offered first (and the default) by a listing with a thread color attr: by the colors' order, as on each
  # line's shade card (see color_sort_key)
  COLOR_SORTS = {
    'color' => 'Color'
  }.freeze

  # the sort offered first (and the default) by a listing with featured products: them first, in their featured order,
  # then the rest by name
  FEATURED_SORTS = {
    'featured' => 'Featured'
  }.freeze

  # the sort offered while the listing is searched, first (and the default): the best keyword matches first
  SEARCH_SORTS = {
    'best-match' => 'Best Match'
  }.freeze

  # the most keywords a search matches on
  MAX_KEYWORDS = 5

  # a keyword's related words (see ProductSearch) go with it in its param, after this (ex: 'ocean|nautical|beach')
  RELATED_SEPARATOR = '|'

  # the most related words a keyword matches on
  MAX_RELATED_WORDS = 5

  # how much a related word's match counts toward a product's search_rank, against the keyword's own
  RELATED_WEIGHT = 0.5

  # when fewer products than this match every keyword (after the filters), the ones matching some of them are shown too
  MIN_EVERY_KEYWORD_MATCHES = 3

  attr_reader :search, :keywords, :sku, :min_price, :max_price, :min_width, :max_width, :min_length, :max_length, :min_stock,
              :selected_types, :selected_quilt_sizes, :selected_difficulties, :selected_fibers, :selected_thicknesses,
              :selected_kinds, :selected_supplier_tokens,
              :selected_thread_line_ids, :selected_package_ids, :selected_price_ranges, :selected_stock, :sort

  # scope: the listing's products; preload supplier_product_profile: [:supplier, :supplier_product_profile_prices]
  # params: the request's params (search = what the shopper typed, shown in the search box; keywords[] = words every
  #   product's name, search text or description must contain (whole words, in any form, see keyword_matches), each
  #   with any related words that can match instead after RELATED_SEPARATOR (ex: 'ocean|nautical|beach');
  #   sku = part of a supplier SKU every product's must have, ignoring case, spaces and punctuation (ex: '80010qk');
  #   type[] = a type attr value, only one at a time;
  #   size[] = QUILT_SIZES keys, or min_width / max_width / min_length / max_length = a custom quilt size in inches,
  #   inclusive (which wins over size[]); difficulty[] = difficulty attr values; fiber[] = thread line fibers (ex:
  #   'COTTON', see thread_lines.fiber; only with a thread line filter); thickness[] = THICKNESSES keys, by the thread
  #   line's tex (only with a thread line filter); kind[] = thread line package kinds (ex: 'BOBBIN', see
  #   thread_line_packages.kind; only with a thread line filter); supplier[] = supplier tokens;
  #   line[] = thread line ids, of the selected suppliers' lines (ignored without a supplier selected);
  #   package[] = thread line package ids, of the selected lines' packages (ignored without a line selected);
  #   price[] = PRICE_RANGES keys, or min_price / max_price = a custom price range, inclusive (which wins over price[]);
  #   sale = '1' for only products on sale (see Product#on_sale?); stock[] = a STOCK_STATUSES key, only one at a time,
  #   or min_stock = the fewest a product must have in stock (see Product#in_stock?), a whole number (which wins over
  #   stock[]);
  #   sort = a sorts key, see sorts)
  # logged_in: whether the shopper is signed in, so members are filtered / sorted by their member price
  # type_attr: the key of the product attr the type filter looks at (ex: 'project'); nil for no type filter
  # quilt_size_attr: the key of the product attr holding a quilt's width in inches (ex: 'width'), which the quilt size
  #   filter groups by while the QUILT_TYPE type (or no type) is selected, counting only quilts; nil for no quilt size
  #   filter
  # quilt_length_attr: the key of the product attr holding a quilt's length in inches (ex: 'length'), for the custom
  #   quilt size's min / max length; nil for a custom quilt size by width only
  # difficulty_attr: the key of the product attr the difficulty filter looks at (ex: 'difficulty'); nil for no
  #   difficulty filter
  # thread_line_attr: the key of the Reference product attr holding a thread's line package (a thread_line_packages
  #   id, ex: 'thread_line_package'), which the package filter looks at, and whose line the thread line filter does; nil
  #   for no thread line / package filter
  # thread_color_attr: the key of the Reference product attr holding a thread's color (a thread_colors id, ex:
  #   'thread_color'), which the color sort orders by (see COLOR_SORTS); nil for no color sort
  # featured_ids: product ids in their featured order (ex: a featured placement's), which the featured sort puts first
  #   (see FEATURED_SORTS); nil or none for no featured sort
  def initialize(scope, params:, logged_in:, type_attr: nil, quilt_size_attr: nil, quilt_length_attr: nil,
                 difficulty_attr: nil, thread_line_attr: nil, thread_color_attr: nil, featured_ids: nil)
    @logged_in = logged_in
    @search = params[:search].to_s.squish.presence
    @keywords = Array(params[:keywords]).filter_map { |keyword| self.class.keyword_param(keyword) }.uniq.first(MAX_KEYWORDS)
    @sku = params[:sku].to_s.downcase.gsub(/[^a-z0-9]/, '').presence
    @min_price, @max_price = number_range_params(params[:min_price], params[:max_price])
    @products = sku_matches(keyword_matches(scope)).to_a
    @type_attr = type_attr&.to_s
    @quilt_size_attr = quilt_size_attr&.to_s
    @quilt_length_attr = quilt_length_attr&.to_s
    @difficulty_attr = difficulty_attr&.to_s
    @thread_line_attr = thread_line_attr&.to_s
    @thread_color_attr = thread_color_attr&.to_s
    @featured_ids = Array(featured_ids)
    @selected_types = (Array(params[:type]).map(&:to_s) & types).first(1)
    if quilt_size_filter?
      @min_width, @max_width = number_range_params(params[:min_width], params[:max_width])
      @min_length, @max_length = number_range_params(params[:min_length], params[:max_length]) if quilt_lengths?
    end
    @selected_quilt_sizes = quilt_size_filter? && !custom_quilt_size? ? Array(params[:size]).map(&:to_s) & QUILT_SIZES.keys : []
    @selected_difficulties = Array(params[:difficulty]).map(&:to_s) & difficulties
    @selected_fibers = Array(params[:fiber]).map(&:to_s) & fibers
    @selected_thicknesses = Array(params[:thickness]).map(&:to_s) & thicknesses
    @selected_kinds = Array(params[:kind]).map(&:to_s) & kinds
    @selected_supplier_tokens = Array(params[:supplier]).map(&:to_s) & supplier_tokens
    # a selected supplier's only line is selected too, and a selected line's only package (ex: Riley Blake's one line), so
    # the next filter shows without checking the only option first. it narrows nothing: a line narrows only its own
    # supplier, and a package only its own line
    @selected_thread_line_ids = Array(params[:line]).map(&:to_s) & selected_suppliers_thread_lines.map { |line| line.id.to_s }
    @selected_thread_line_ids |= only_options(selected_suppliers_thread_lines, :supplier_id)
    @selected_package_ids = Array(params[:package]).map(&:to_s) & selected_lines_packages.map { |package| package.id.to_s }
    @selected_package_ids |= only_options(selected_lines_packages, :thread_line_id)
    @selected_price_ranges = custom_price? ? [] : Array(params[:price]).map(&:to_s) & PRICE_RANGES.keys
    @on_sale = params[:sale].to_s == '1'
    @min_stock = number_param(params[:min_stock])&.ceil
    @selected_stock = custom_stock? ? [] : (Array(params[:stock]).map(&:to_s) & STOCK_STATUSES.keys).first(1)
    @sort = sorts.key?(params[:sort].to_s) ? params[:sort].to_s : sorts.keys.first
  end

  # -----------------------------------------------------------------------------

  # a keywords[] param, tidied: a lowercase keyword, then at most MAX_RELATED_WORDS related words after
  # RELATED_SEPARATOR (ex: ' Ocean |NAUTICAL' => 'ocean|nautical'); nil when the keyword itself is blank, so a related
  # word never stands in for it
  def self.keyword_param(value)
    word, *related = value.to_s.split(RELATED_SEPARATOR).map { |part| part.squish.downcase }
    return if word.blank?
    [word, *(related.compact_blank.uniq - [word]).first(MAX_RELATED_WORDS)].join(RELATED_SEPARATOR)
  end

  # the THICKNESSES key a thread line's tex is in (ex: 23.6 => 'fine'); nil without a tex
  def self.thickness_key(tex)
    return if tex.nil?
    THICKNESSES.find { |_, (_, min, max)| (min.nil? || tex >= min) && (max.nil? || tex < max) }&.first
  end

  # -----------------------------------------------------------------------------

  # the products matching every selected filter (all of them when none are selected), in the selected sort order
  def products
    @filtered ||= sorted(@products.select { |product| matches?(product) })
  end

  # the sort options: SEARCH_SORTS first (and the default) while the listing is searched, then FEATURED_SORTS (with
  # featured ids), then COLOR_SORTS (with a thread color attr), then SORTS
  def sorts
    listing_sorts = @thread_color_attr ? COLOR_SORTS.merge(SORTS) : SORTS
    listing_sorts = FEATURED_SORTS.merge(listing_sorts) if @featured_ids.any?
    searched? ? SEARCH_SORTS.merge(listing_sorts) : listing_sorts
  end

  def default_sort? = @sort == sorts.keys.first

  # whether fewer than MIN_EVERY_KEYWORD_MATCHES products match every keyword along with the selected filters, so the
  # ones matching only some keywords are shown too, after them; false when there are none of those to add
  def partial_keyword_match?
    return @partial_keyword_match if defined?(@partial_keyword_match)

    @partial_keyword_match = if @keyword_group_count.to_i < 2 then false
                             else
                               matching = @products.select { |product| matches?(product, except: :keywords) }
                               @every_keyword_count = matching.count { |product| every_keyword_match?(product) }
                               @every_keyword_count < MIN_EVERY_KEYWORD_MATCHES && matching.size > @every_keyword_count
                             end
  end

  # how many products match every keyword along with the selected filters, when partial matches are shown too
  def every_keyword_count = partial_keyword_match? ? @every_keyword_count : 0

  # the params for this listing with the given changes (ex: a different sort), leaving out empty / default values
  def params_with(**changes)
    { search: @search, keywords: @keywords, sku: @sku, min_price: number_value(@min_price), max_price: number_value(@max_price),
      type: @selected_types, size: @selected_quilt_sizes, min_width: number_value(@min_width),
      max_width: number_value(@max_width), min_length: number_value(@min_length), max_length: number_value(@max_length),
      difficulty: @selected_difficulties, fiber: @selected_fibers, thickness: @selected_thicknesses, kind: @selected_kinds,
      supplier: @selected_supplier_tokens, line: @selected_thread_line_ids, package: @selected_package_ids,
      price: @selected_price_ranges, sale: ('1' if @on_sale), stock: @selected_stock, min_stock: @min_stock, sort: @sort }
      .merge(changes)
      .compact_blank
      .reject { |key, value| key == :sort && value == sorts.keys.first }
  end

  def any_selected?
    [@selected_types, @selected_quilt_sizes, @selected_difficulties, @selected_fibers, @selected_thicknesses, @selected_kinds,
     @selected_supplier_tokens,
     @selected_thread_line_ids, @selected_package_ids, @selected_price_ranges, @selected_stock].any?(&:any?) ||
      custom_price? || custom_quilt_size? || custom_stock? || @on_sale
  end

  # whether any filter is selected besides the suppliers and what selecting them selects on its own (a supplier's only
  # line, a line's only package), for a listing whose supplier is always selected (ex: /riley-blake-thread)
  def any_selected_besides_supplier?
    only_lines = only_options(selected_suppliers_thread_lines, :supplier_id)
    only_packages = only_options(selected_lines_packages, :thread_line_id)
    [@selected_types, @selected_quilt_sizes, @selected_difficulties, @selected_fibers, @selected_thicknesses, @selected_kinds,
     @selected_thread_line_ids - only_lines, @selected_package_ids - only_packages, @selected_price_ranges,
     @selected_stock].any?(&:any?) || custom_price? || custom_quilt_size? || custom_stock? || @on_sale
  end

  # whether only products on sale are shown
  def on_sale? = @on_sale

  # whether the listing is narrowed by a search
  def searched? = @search.present? || @keywords.any? || @sku.present?

  # each keyword with its related words: [keyword, related words] (ex: ['ocean', ['nautical', 'beach']])
  def keyword_groups
    @keywords.map { |keyword| keyword.split(RELATED_SEPARATOR).then { |word, *related| [word, related] } }
  end

  # the params to log for this listing (see ListingFilter): the keywords as the shopper's own words, so the same search
  # groups together whatever related words were added; those are kept by keyword under related
  def logged_params
    related = keyword_groups.to_h.select { |_, words| words.any? }
    params_with(keywords: keyword_groups.map(&:first)).merge(related:).compact_blank
  end

  # whether the price filter is a custom min / max price (rather than price ranges)
  def custom_price? = @min_price.present? || @max_price.present?

  # whether the quilt size filter is a custom min / max width and length (rather than quilt sizes)
  def custom_quilt_size? = [@min_width, @max_width, @min_length, @max_length].any?(&:present?)

  # whether the stock filter is a minimum quantity in stock (rather than in / out of stock)
  def custom_stock? = @min_stock.present?

  # whether the listing has a type filter, and any of its products have a type to filter by
  def type_filter? = types.any?

  # the type options, in the type attr's option order: [type, label, count], counting the products that match the
  # other filters (the quilt size filter only for the quilt type) so each count is what selecting that type would add
  def type_options
    matching = @products.select { |product| matches?(product, except: [:type, :size, :keywords]) }
    types.map do |value|
      count = keyword_count(matching.select { |product| type(product) == value && (value != QUILT_TYPE || quilt_size_match?(product)) })
      [value, type_label(value), count]
    end
  end

  # a type's name (ex: 'table_runner' => 'Table Runner'): its option's handle, or the value humanized when it's no
  # longer an option
  def type_label(value) = option_handles(@type_attr)[value] || value.humanize

  # every type in the listing (the filter drawer lists them all, whatever else is selected), in the type attr's option
  # order
  def types = @types ||= select_values(@type_attr)

  # whether the listing offers the quilt size filter (its section shows in the filter drawer while quilt is checked)
  def quilt_sizes? = @quilt_size_attr.present? && types.include?(QUILT_TYPE)

  # whether the quilt size filter applies: while the quilt type is selected, or no type is (when it matches only quilts)
  def quilt_size_filter? = quilt_sizes? && (@selected_types.empty? || @selected_types == [QUILT_TYPE])

  # whether the custom quilt size has a min / max length (as well as width)
  def quilt_lengths? = quilt_sizes? && @quilt_length_attr.present?

  # the quilt size options: [key, label, count], counting the quilts that match the other filters
  def quilt_size_options
    matching = @products.select { |product| type(product) == QUILT_TYPE && matches?(product, except: [:size, :keywords]) }
    QUILT_SIZES.map do |key, (label, min, max)|
      [key, label, keyword_count(matching.select { |product| in_range?(quilt_width(product), min, max) })]
    end
  end

  # whether the listing has a difficulty filter, and any of its products have a difficulty to filter by
  def difficulty_filter? = difficulties.any?

  # the difficulty options, in the difficulty attr's option order: [difficulty, label, count], counting the products
  # that match the other filters so each count is what selecting that difficulty would add
  def difficulty_options
    matching = @products.select { |product| matches?(product, except: [:difficulty, :keywords]) }
    difficulties.map do |value|
      [value, difficulty_label(value), keyword_count(matching.select { |product| difficulty(product) == value })]
    end
  end

  # a difficulty's name (ex: 'confident_beginner' => 'Confident Beginner'): its option's handle, or the value
  # humanized when it's no longer an option
  def difficulty_label(value) = option_handles(@difficulty_attr)[value] || value.humanize

  # every difficulty in the listing (the filter drawer lists them all, whatever else is selected), in the difficulty
  # attr's option order
  def difficulties = @difficulties ||= select_values(@difficulty_attr)

  # whether the listing has a fiber filter (with a thread line filter), and any of its products' lines have a fiber
  def fiber_filter? = fibers.any?

  # the fiber options, by name: [fiber, label, count], counting the products that match the other filters so each
  # count is what selecting that fiber would add
  def fiber_options
    matching = @products.select { |product| matches?(product, except: [:fiber, :keywords]) }
    fibers.map { |value| [value, fiber_label(value), keyword_count(matching.select { |product| fiber(product) == value })] }
  end

  # a fiber's name (ex: 'POLYESTER' => 'Polyester')
  def fiber_label(value) = value.capitalize

  # every fiber of the listing's thread lines, by name (the filter drawer lists them all, whatever else is selected)
  def fibers = @fibers ||= thread_lines.filter_map(&:fiber).uniq.sort

  # whether the listing has a thickness filter (with a thread line filter), and any of its products' lines have a tex
  def thickness_filter? = thicknesses.any?

  # the thickness options, finest first: [THICKNESSES key, label, count], counting the products that match the other
  # filters so each count is what selecting that thickness would add
  def thickness_options
    matching = @products.select { |product| matches?(product, except: [:thickness, :keywords]) }
    thicknesses.map { |key| [key, THICKNESSES[key].first, keyword_count(matching.select { |product| thickness(product) == key })] }
  end

  # every thickness of the listing's thread lines, finest first (the filter drawer lists them all, whatever else is
  # selected)
  def thicknesses
    @thicknesses ||= begin
      keys = thread_lines.filter_map { |line| self.class.thickness_key(line.tex) }
      THICKNESSES.keys & keys
    end
  end

  # whether the listing has a format filter (with a thread line filter), and any of its products' packages have a kind
  def kind_filter? = kinds.any?

  # the format options, in the kinds' order (ex: spool, cone, prewound bobbin): [kind, label, count], counting the
  # products that match the other filters so each count is what selecting that kind would add
  def kind_options
    matching = @products.select { |product| matches?(product, except: [:kind, :keywords]) }
    kinds.map { |value| [value, kind_label(value), keyword_count(matching.select { |product| kind(product) == value })] }
  end

  # a kind's name (ex: 'BOBBIN' => 'Prewound Bobbin', see ThreadLinePackage.kind_label)
  def kind_label(value) = ThreadLinePackage.kind_label(value)

  # every kind of the listing's packages, in the kinds' order (the filter drawer lists them all, whatever else is
  # selected)
  def kinds = @kinds ||= ThreadLinePackage.kinds & packages.map(&:kind)

  # the supplier options, by name: [supplier, count], counting the products that match the other filters so each
  # count is what selecting that supplier would add. every supplier in the listing is an option, even with no matching
  # products, so a selected supplier stays checked (and isn't dropped when the filters are applied again)
  def supplier_options
    matching = @products.select { |product| matches?(product, except: [:supplier, :keywords]) }
    suppliers.map { |supplier| [supplier, keyword_count(matching.select { |product| supplier(product) == supplier })] }
  end

  # every supplier in the listing, by name (the filter drawer lists them all, whatever else is selected)
  def suppliers = @suppliers ||= @products.map { |product| supplier(product) }.uniq.sort_by { |supplier| supplier.handle.downcase }

  # whether the listing has a thread line filter, and any of its products have a line to filter by (its section shows
  # in the filter drawer while a supplier with lines is checked)
  def thread_lines? = thread_lines.any?

  # whether the thread line filter applies: only while a supplier with lines in the listing is selected
  def thread_line_filter? = selected_suppliers_thread_lines.any?

  # every thread line in the listing, grouped by supplier: [supplier, lines], suppliers by name and their lines in
  # order (the filter drawer lists them all, showing only the checked suppliers' lines)
  def thread_line_groups
    suppliers.filter_map do |supplier|
      lines = thread_lines.select { |line| line.supplier_id == supplier.id }
      [supplier, lines] if lines.any?
    end
  end

  # the selected suppliers' thread line options, grouped by supplier: [supplier, [[line, count]]], counting the
  # products that match the other filters so each count is what selecting that line would add. every line of a
  # selected supplier is an option, even with no matching products, so a selected line stays checked
  def thread_line_options
    matching = @products.select { |product| matches?(product, except: [:line, :keywords]) }
    thread_line_groups.filter_map do |supplier, lines|
      next unless @selected_supplier_tokens.include?(supplier.token)
      [supplier, lines.map { |line| [line, keyword_count(matching.select { |product| thread_line(product) == line })] }]
    end
  end

  # whether the listing has a package filter, and any of its products have a package to filter by (its section shows
  # in the filter drawer while a line with packages is checked)
  def packages? = packages.any?

  # whether the package filter applies: only while a thread line with packages in the listing is selected
  def package_filter? = selected_lines_packages.any?

  # every package in the listing, grouped by thread line: [line, packages], lines and their packages in order (the
  # filter drawer lists them all, showing only the checked lines' packages)
  def package_groups
    thread_lines.filter_map do |line|
      line_packages = packages.select { |package| package.thread_line_id == line.id }
      [line, line_packages] if line_packages.any?
    end
  end

  # the selected lines' package options, grouped by line: [line, [[package, count]]], counting the products that match
  # the other filters so each count is what selecting that package would add. every package of a selected line is an
  # option, even with no matching products, so a selected package stays checked
  def package_options
    matching = @products.select { |product| matches?(product, except: [:package, :keywords]) }
    package_groups.filter_map do |line, line_packages|
      next unless @selected_thread_line_ids.include?(line.id.to_s)
      [line, line_packages.map { |package| [package, keyword_count(matching.select { |product| package(product) == package })] }]
    end
  end

  # each product's [supplier token, PRICE_RANGES key (nil without a price), type (nil without one), QUILT_SIZES key
  # (nil without a width), difficulty (nil without one), price (nil without one), STOCK_STATUSES key, quilt width and
  # length (nil for any other product, or without one), whether it's on sale, whether it matches every keyword, thread
  # line id and package id (strings; nil without one), fiber and THICKNESSES key (nil without one), package kind (nil
  # without one), quantity in stock], so the filter drawer can count the matching products as boxes are checked, before
  # the filters are applied (counting like keyword_count, with MIN_EVERY_KEYWORD_MATCHES)
  def facets
    @products.map do |product|
      quilt = type(product) == QUILT_TYPE
      [supplier(product).token, price_range_key(product), type(product), quilt_size_key(product), difficulty(product),
       price(product)&.to_f, stock_key(product), (quilt_width(product)&.to_f if quilt),
       (quilt_length(product)&.to_f if quilt), product.on_sale?(hawthorne), every_keyword_match?(product),
       thread_line(product)&.id&.to_s, package(product)&.id&.to_s, fiber(product), thickness(product), kind(product),
       product.inventory_on_hand.to_f]
    end
  end

  # how many products on sale match the other filters, for the on sale option's count
  def sale_count
    keyword_count(@products.select { |product| matches?(product, except: [:sale, :keywords]) && product.on_sale?(hawthorne) })
  end

  # the price range options: [key, label, count], counting the products that match the other filters
  def price_range_options
    matching = @products.select { |product| matches?(product, except: [:price, :keywords]) }
    PRICE_RANGES.map do |key, (label, min, max)|
      [key, label, keyword_count(matching.select { |product| in_range?(price(product), min, max) })]
    end
  end

  # the stock options: [key, label, count], counting the products that match the other filters
  def stock_options
    matching = @products.select { |product| matches?(product, except: [:stock, :keywords]) }
    STOCK_STATUSES.map { |key, label| [key, label, keyword_count(matching.select { |product| stock_key(product) == key })] }
  end

  # -----------------------------------------------------------------------------

  private

  # by name, by featured (the featured ids in their order, then the rest by name), by best keyword match (more keywords
  # matched, then search_rank, then name: so with partial keyword matches, the ones matching every keyword come first),
  # by color (see color_sort_key, then name) or by the shopper's price (then name); products without a price go last. a
  # name / featured / color / price sort orders every product the same
  # way, partial keyword matches or not
  def sorted(products)
    by_name = products.sort_by { |product| product.handle.downcase }
    return by_name if @sort == 'name'
    if @sort == 'featured'
      return by_name.sort_by.with_index { |product, i| [@featured_ids.index(product.product_id) || @featured_ids.size, i] }
    end
    return by_name.sort_by.with_index { |product, i| [color_sort_key(product), i] } if @sort == 'color'
    if @sort == 'best-match'
      return by_name.sort_by.with_index do |product, i|
        [-product.attributes['keywords_matched'].to_i, -product.attributes['search_rank'].to_f, i]
      end
    end
    priced, unpriced = by_name.partition { |product| price(product) }
    direction = @sort == 'price-desc' ? -1 : 1
    priced.sort_by.with_index { |product, i| [price(product) * direction, i] } + unpriced
  end

  def supplier_tokens = @products.map { |product| supplier(product).token }.uniq

  # the selected suppliers' thread lines in the listing, in order: the ones the thread line filter offers
  def selected_suppliers_thread_lines
    @selected_suppliers_thread_lines ||= begin
      ids = suppliers.select { |supplier| @selected_supplier_tokens.include?(supplier.token) }.map(&:id)
      thread_lines.select { |line| ids.include?(line.supplier_id) }
    end
  end

  # every thread line in the listing, in order: by order_nbr, then name, comparing numbers as numbers (ex: 8wt, 12wt,
  # 28wt)
  def thread_lines
    @thread_lines ||= @products.filter_map { |product| thread_line(product) }
                               .uniq
                               .sort_by { |line| [line.order_nbr, natural_key(line.handle)] }
  end

  # the selected lines' packages in the listing, in order: the ones the package filter offers
  def selected_lines_packages
    @selected_lines_packages ||= packages.select { |package| @selected_thread_line_ids.include?(package.thread_line_id.to_s) }
  end

  # every package in the listing, in order: by order_nbr, then length, then name (ex: Small Spool, Large Spool, Cone)
  def packages
    @packages ||= @products.filter_map { |product| package(product) }
                           .uniq
                           .sort_by { |package| [package.order_nbr, package.length_m || 0, natural_key(package.handle)] }
  end

  # a product's place in the color sort: by supplier (by name), then its color's place on its line's shade card (see
  # shade_card_sort_key), then color number (comparing numbers as numbers, for a line without a card) and name, then its line and package in their filter order (ex: Aurifil
  # 2110 Light Lemon: 12wt Small Spool, 12wt Large Spool, ..., 28wt Small Spool); a product without a color goes after
  # its supplier's colors
  def color_sort_key(product)
    @line_ranks ||= thread_lines.each_with_index.to_h { |line, i| [line.id, i] }
    @package_ranks ||= packages.each_with_index.to_h { |package, i| [package.id, i] }
    color = thread_color(product)
    package = package(product)
    [supplier(product).handle.downcase, color ? 0 : 1, *shade_card_sort_key(package&.thread_line, color),
     natural_key((color&.color_nbr).to_s), (color&.handle).to_s.downcase, @line_ranks.fetch(package&.thread_line_id, -1),
     @package_ranks.fetch(package&.id, -1)]
  end

  # a product's place by its line's shade card (see ThreadShadeCard): its card (a supplier's cards by name, then lines
  # without one), then its color's place on the card. a color not on the card, or a line without a card, goes after the
  # card's colors (then by color number, see color_sort_key). cards are kept apart, since a color can be in different
  # places on two cards (ex: Mettler 0075 on Silk-Finish Cotton and on Metrosene)
  def shade_card_sort_key(line, color)
    load_shade_cards
    card_id = line&.thread_shade_card_id
    place = card_id && color && @shade_card_places[[card_id, color.id]]
    [@shade_card_ranks.fetch(card_id, @shade_card_ranks.size), place ? 0 : 1, place || 0]
  end

  # the listing's lines' shade cards, ranked by name, and their colors' places, looked up at once
  def load_shade_cards
    return if @shade_card_places

    card_ids = thread_lines.filter_map(&:thread_shade_card_id).uniq
    @shade_card_ranks = ThreadShadeCard.where(thread_shade_card_id: card_ids).order(Arel.sql('LOWER(handle)'), :thread_shade_card_id)
                                       .pluck(:thread_shade_card_id).each_with_index.to_h
    color_ids = @products.filter_map { |product| thread_color(product)&.id }.uniq
    @shade_card_places = ThreadShadeCardColor.where(thread_shade_card_id: card_ids, thread_color_id: color_ids)
                                             .pluck(:thread_shade_card_id, :thread_color_id, :order_nbr)
                                             .to_h { |card_id, color_id, order_nbr| [[card_id, color_id], order_nbr] }
  end

  # a name's sort key, comparing the numbers in it as numbers (ex: 8wt before 12wt)
  def natural_key(text)
    text.downcase.scan(/\d+|\D+/).map { |part| part.match?(/\d/) ? [0, part.to_i] : [1, part] }
  end

  # a min / max param pair (ex: min_price / max_price) as numbers, swapped when the min is over the max
  def number_range_params(min, max)
    min, max = number_param(min), number_param(max)
    min && max && min > max ? [max, min] : [min, max]
  end

  # a price / size param as a number (nil when it's blank, not a number, or not positive)
  def number_param(value)
    number = Float(value.to_s, exception: false)
    number if number&.positive?
  end

  # a price / size limit for the listing's params (ex: 100 rather than 100.0)
  def number_value(number) = number && (number % 1).zero? ? number.to_i : number

  # the scope narrowed to the products matching any keyword (by the keyword or one of its related words), each with how
  # many keywords it matches (keywords_matched) and its search_rank (how well it matches: a match in the name counts
  # most, then the search text, then the description, and a related word's match counts RELATED_WEIGHT of the
  # keyword's own). which of them are shown is decided along with the filters (see keyword_match?). matched in
  # postgres (see products.search_vector): whole words, in any form (ex: bunnies matches bunny), and a keyword of
  # several words as a phrase (ex: table runner)
  def keyword_matches(scope)
    return scope if @keywords.empty?

    query = ->(word) { scope.klass.sanitize_sql_array(["phraseto_tsquery('english', ?)", word]) }
    either = ->(words) { "(#{words.map(&query).join(' || ')})" }
    groups = keyword_groups.map { |word, related| either.([word, *related]) }
    related = keyword_groups.flat_map(&:last)
    @keyword_group_count = groups.size

    rank = "ts_rank_cd(products.search_vector, #{either.(keyword_groups.map(&:first))})"
    rank += " + #{RELATED_WEIGHT} * ts_rank_cd(products.search_vector, #{either.(related)})" if related.any?
    matched = groups.map { |group| "(products.search_vector @@ #{group})::int" }.join(' + ')
    # the scope's own columns when it picks them (ex: Product.listing_columns), otherwise all of them
    columns = scope.select_values.empty? ? 'products.*, ' : ''
    scope.select("#{columns}#{rank} AS search_rank, #{matched} AS keywords_matched")
         .where("products.search_vector @@ (#{groups.join(' || ')})")
  end

  # the scope narrowed to the products whose supplier SKU has the sku param in it, ignoring case, spaces and
  # punctuation (ex: 80010qk matches 80010QK-X)
  def sku_matches(scope)
    return scope if @sku.nil?
    scope.where("regexp_replace(lower(products.supplier_sku), '[^a-z0-9]', '', 'g') LIKE ?", "%#{@sku}%")
  end

  # how many of the products (each matching some keyword) would be shown for the keywords: the ones matching every
  # keyword, or all of them when fewer than MIN_EVERY_KEYWORD_MATCHES do (see partial_keyword_match?); so an option's
  # count is what the listing would show with it selected
  def keyword_count(products)
    every = products.count { |product| every_keyword_match?(product) }
    every >= MIN_EVERY_KEYWORD_MATCHES ? every : products.size
  end

  # whether the product matches every keyword (true without any)
  def every_keyword_match?(product) = product.attributes['keywords_matched'].to_i >= @keyword_group_count.to_i

  # whether the product is shown for the keywords: it matches every one, or only some while partial matches are shown
  # (see partial_keyword_match?)
  def keyword_match?(product) = every_keyword_match?(product) || partial_keyword_match?

  # whether the shopper's price is within the custom min / max price (inclusive)
  def price_limit_match?(product)
    price = price(product)
    price.present? && (@min_price.nil? || price >= @min_price) && (@max_price.nil? || price <= @max_price)
  end

  # whether the quilt's width and length are within the custom min / max width and length (inclusive)
  def quilt_size_limit_match?(product)
    within?(quilt_width(product), @min_width, @max_width) && within?(quilt_length(product), @min_length, @max_length)
  end

  # whether a value is within an inclusive min / max; nil limits are open, and with no limits any value (or none) is
  def within?(value, min, max)
    return true if min.nil? && max.nil?
    value.present? && (min.nil? || value >= min) && (max.nil? || value <= max)
  end

  # whether the product matches the keywords and every selected filter, leaving out the given ones (:keywords, :type,
  # :size, :difficulty, :fiber, :thickness, :kind, :supplier, :line, :package, :price, :sale, :stock), so an option's count can be what selecting
  # it would add
  def matches?(product, except: [])
    except = Array(except)
    (except.include?(:keywords) || keyword_match?(product)) &&
      (except.include?(:type) || type_match?(product)) &&
      (except.include?(:size) || quilt_size_match?(product)) &&
      (except.include?(:difficulty) || difficulty_match?(product)) &&
      (except.include?(:fiber) || fiber_match?(product)) &&
      (except.include?(:thickness) || thickness_match?(product)) &&
      (except.include?(:kind) || kind_match?(product)) &&
      (except.include?(:supplier) || supplier_match?(product)) &&
      (except.include?(:line) || thread_line_match?(product)) &&
      (except.include?(:package) || package_match?(product)) &&
      (except.include?(:price) || price_match?(product)) &&
      (except.include?(:sale) || sale_match?(product)) &&
      (except.include?(:stock) || stock_match?(product))
  end

  def type_match?(product)
    @selected_types.empty? || @selected_types.include?(type(product))
  end

  # a selected size matches only quilts (with no type selected, the other products would otherwise match a custom size
  # by their own width)
  def quilt_size_match?(product)
    return true if !custom_quilt_size? && @selected_quilt_sizes.empty?
    return false unless type(product) == QUILT_TYPE
    return quilt_size_limit_match?(product) if custom_quilt_size?
    @selected_quilt_sizes.any? { |key| in_range?(quilt_width(product), *QUILT_SIZES[key].drop(1)) }
  end

  def difficulty_match?(product)
    @selected_difficulties.empty? || @selected_difficulties.include?(difficulty(product))
  end

  def fiber_match?(product)
    @selected_fibers.empty? || @selected_fibers.include?(fiber(product))
  end

  def thickness_match?(product)
    @selected_thicknesses.empty? || @selected_thicknesses.include?(thickness(product))
  end

  def kind_match?(product)
    @selected_kinds.empty? || @selected_kinds.include?(kind(product))
  end

  def supplier_match?(product)
    @selected_supplier_tokens.empty? || @selected_supplier_tokens.include?(supplier(product).token)
  end

  # a selected line narrows only its own supplier, so a supplier without a line selected keeps all its lines (ex: Aurifil
  # and Mettler checked, with Aurifil 50wt, shows Aurifil 50wt and every Mettler line)
  def thread_line_match?(product)
    return true if @selected_thread_line_ids.empty?
    return true unless line_suppliers_selected.include?(supplier(product).id)
    @selected_thread_line_ids.include?(thread_line(product)&.id.to_s)
  end

  # the ids of the suppliers with a line selected
  def line_suppliers_selected
    @line_suppliers_selected ||= selected_suppliers_thread_lines.select { |line| @selected_thread_line_ids.include?(line.id.to_s) }
                                                                .map(&:supplier_id).uniq
  end

  # a selected package narrows only its own line, so a line without a package selected keeps all its packages (ex: 12wt
  # Cone and 50wt checked shows 12wt cones and every 50wt)
  def package_match?(product)
    return true if @selected_package_ids.empty?
    package = package(product)
    return true unless package_lines_selected.include?(package&.thread_line_id)
    @selected_package_ids.include?(package.id.to_s)
  end

  # the ids of the lines with a package selected
  def package_lines_selected
    @package_lines_selected ||= selected_lines_packages.select { |package| @selected_package_ids.include?(package.id.to_s) }
                                                       .map(&:thread_line_id).uniq
  end

  def price_match?(product)
    return price_limit_match?(product) if custom_price?
    return true if @selected_price_ranges.empty?
    @selected_price_ranges.any? { |key| in_range?(price(product), *PRICE_RANGES[key].drop(1)) }
  end

  def sale_match?(product)
    !@on_sale || product.on_sale?(hawthorne)
  end

  def stock_match?(product)
    return product.inventory_on_hand.to_d >= @min_stock if custom_stock?
    @selected_stock.empty? || @selected_stock.include?(stock_key(product))
  end

  def stock_key(product) = product.in_stock? ? 'in-stock' : 'out-of-stock'

  def price_range_key(product)
    PRICE_RANGES.find { |_, (_, min, max)| in_range?(price(product), min, max) }&.first
  end

  # the QUILT_SIZES key for a quilt's width (nil for any other product, or a quilt without a width)
  def quilt_size_key(product)
    return unless type(product) == QUILT_TYPE
    QUILT_SIZES.find { |_, (_, min, max)| in_range?(quilt_width(product), min, max) }&.first
  end

  def in_range?(value, min, max)
    value.present? && (min.nil? || value >= min) && (max.nil? || value < max)
  end

  # the price this shopper sees, looked up once per product
  def price(product)
    (@prices ||= {})[product.product_id] ||= product.price_for_shopper(logged_in: @logged_in, hawthorne:)
  end

  def type(product) = select_value(product, @type_attr)

  def difficulty(product) = select_value(product, @difficulty_attr)

  # the product's fiber, from its thread line (nil without a thread line filter, or when the line has none)
  def fiber(product) = thread_line(product)&.fiber

  # the product's THICKNESSES key, from its thread line's tex (nil without a thread line filter, or when the line has no
  # tex)
  def thickness(product) = self.class.thickness_key(thread_line(product)&.tex)

  # the ids (strings) of the options that are the only one of their group (ex: lines by supplier_id: a supplier's only
  # line)
  def only_options(options, group_key)
    options.group_by(&group_key).values.select(&:one?).map { |(option)| option.id.to_s }
  end

  # the product's package kind (ex: 'SPOOL'; nil without a thread line filter, or without a package)
  def kind(product) = package(product)&.kind

  # the product's value for a Select attr (nil without the attr, or when it isn't set)
  def select_value(product, key)
    return if key.nil?
    value = product.attr_value(key)
    value if value.is_a?(String) && value.present?
  end

  # every value of a Select attr in the listing, in the attr's option order; a value that's no longer an option goes
  # last, by name
  def select_values(key)
    order = option_handles(key).keys
    @products.filter_map { |product| select_value(product, key) }
             .uniq
             .sort_by { |value| [order.index(value) || order.size, value.downcase] }
  end

  # the active options of a Select attr for the listing's product types, in order: value => handle
  def option_handles(key)
    return {} if key.nil?
    @option_handles ||= ProductTypeAttr.includes(:product_attr, :product_type_attr_options)
                                       .where(product_type_id: @products.map(&:product_type_id).uniq)
                                       .group_by(&:key)
                                       .transform_values { |type_attrs| active_option_handles(type_attrs) }
    @option_handles.fetch(key, {})
  end

  def active_option_handles(type_attrs)
    type_attrs.flat_map { |type_attr| type_attr.product_type_attr_options.select(&:active?) }
              .to_h { |option| [option.value, option.handle] }
  end

  # the product's width for the quilt size filter, in inches (nil without a quilt size filter, or when it isn't set)
  def quilt_width(product)
    return if @quilt_size_attr.nil?
    value = product.attr_value(@quilt_size_attr)
    value if value.is_a?(Numeric)
  end

  # the product's length for the custom quilt size, in inches (nil without a length attr, or when it isn't set)
  def quilt_length(product)
    return if @quilt_length_attr.nil?
    value = product.attr_value(@quilt_length_attr)
    value if value.is_a?(Numeric)
  end

  # the product's thread line package (nil without a thread line filter, or when it isn't set). every package in the
  # listing is looked up, with its line, at once
  def package(product)
    return if @thread_line_attr.nil?
    @thread_line_packages ||= begin
      ids = @products.filter_map { |item| item.attr_value(@thread_line_attr) }.uniq
      ThreadLinePackage.includes(:thread_line).where(thread_line_package_id: ids).index_by(&:id)
    end
    @thread_line_packages[product.attr_value(@thread_line_attr)]
  end

  # the product's thread color (nil without a color sort, or when it isn't set). every color in the listing is looked
  # up at once
  def thread_color(product)
    return if @thread_color_attr.nil?
    @thread_colors ||= begin
      ids = @products.filter_map { |item| item.attr_value(@thread_color_attr) }.uniq
      ThreadColor.where(thread_color_id: ids).index_by(&:id)
    end
    @thread_colors[product.attr_value(@thread_color_attr)]
  end

  # the product's thread line, via its package
  def thread_line(product) = package(product)&.thread_line

  # the supplier via the (preloaded) profile; always the same as products.supplier_id
  def supplier(product) = product.supplier_product_profile.supplier

  def hawthorne = @hawthorne ||= Marketplace.hawthorne

end
