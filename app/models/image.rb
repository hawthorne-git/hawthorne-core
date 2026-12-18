class Image < ActiveRecordBaseApp

  include HawthorneCore::CanBeSoftDeleted,
          HawthorneCore::HasToken

  # exclude :touch so active storage attaching/analyzing the file (which touches
  # the record via the attachment's touch: true) doesn't log empty update versions
  has_paper_trail versions: { class_name: 'Version' }, on: %i[create update destroy]

  has_one_attached :file

  belongs_to :image_type, class_name: 'ImageType'

  validate :image_type_active_when_activating

  # a replaced file (see ImageHelper#attach_image_helper bumping file_version) is described again, even over a hand
  # edit, since the old visual description no longer matches it; so is one AI is turned back on for (ex: after a hand
  # edit)
  before_update :reset_visual_description,
                if: -> { file_version_changed? || will_save_change_to_update_visual_description_with_ai?(to: true) }

  # a supplier main image is described for product search once its file is uploaded or replaced, it becomes a supplier
  # main image, or AI is turned back on for it (see Ai::ImageVisualDescriptionJob, which skips one that doesn't need it)
  after_commit -> { Ai::ImageVisualDescriptionJob.perform_later(image_id:) }, on: [:create, :update], if: :visual_description_wanted?

  # its products' search text is written from its visual description (see Ai::ProductSearchTextJob), so it's written
  # again when the description is (by AI or by hand)
  after_commit :queue_product_search_text, on: :update, if: -> { supplier_main_image? && saved_change_to_visual_description? }

  # -----------------------------------------------------------------------------

  self.table_name = 'images'
  self.primary_key = 'image_id'

  def id = image_id

  # the large columns a long listing's images (see Product.preload_listing_images) don't read, so they aren't loaded:
  # the visual description, which is only written for product search (see Ai::ImageVisualDescriptionJob)
  LISTING_SKIPPED_COLUMNS = %w[visual_description visual_attrs].freeze

  # every column but LISTING_SKIPPED_COLUMNS; reading a skipped one off the images raises
  # ActiveModel::MissingAttributeError
  scope :listing_columns, -> { select(*(column_names - LISTING_SKIPPED_COLUMNS).map { |column| arel_table[column] }) }

  # whether this is a product's supplier main image (see Product::SUPPLIER_MAIN_IMAGE_TYPE)
  def supplier_main_image? = image_type&.handle == Product::SUPPLIER_MAIN_IMAGE_TYPE

  # -----------------------------------------------------------------------------

  private

  # whether the last save means a supplier main image should be described (again)
  def visual_description_wanted?
    supplier_main_image? &&
      (%w[file_key file_version image_type_id].any? { |column| saved_change_to_attribute?(column) } ||
        saved_change_to_update_visual_description_with_ai?(to: true))
  end

  def queue_product_search_text
    ProductImage.where(image_id:, deleted: false).distinct.pluck(:product_id).each do |product_id|
      Ai::ProductSearchTextJob.perform_later(product_id:)
    end
  end

  def reset_visual_description
    self.visual_description = nil
    self.visual_attrs = nil
    self.visual_description_ai_model_prompt_id = nil
    self.update_visual_description_with_ai = true
  end

  # an inactive image cannot be set as active while its image type is inactive
  def image_type_active_when_activating
    return unless deleted_changed? && !deleted?
    if image_type&.deleted?
      errors.add(:base, "Cannot be set as active while its image type '#{image_type.handle}' is inactive")
    end
  end

end
