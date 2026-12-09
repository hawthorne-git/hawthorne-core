class SupplierPage < ActiveRecordBaseApp

  include HawthorneCore::CanBeSoftDeleted

  has_paper_trail versions: { class_name: 'Version' }

  # a supplier has one page per product type (the same as the unique index)
  validates :product_type_id, uniqueness: { scope: :supplier_id }

  belongs_to :supplier
  belongs_to :product_type
  # the banner at the top of the page (an image of type Supplier / Hero)
  belongs_to :hero_image, class_name: 'Image', foreign_key: :hero_image_id, optional: true

  attr_accessor :hero_image_file

  # -----------------------------------------------------------------------------

  self.table_name = 'supplier_pages'
  self.primary_key = 'supplier_page_id'

  def id = supplier_page_id

  # its supplier then product type (ex: "Aurifil Thread")
  def display_name = "#{supplier.handle} #{product_type.handle}"

  # the active page for a supplier and product type, by their names (ex: for('Aurifil', 'Thread')); nil when none
  def self.for(supplier_handle, product_type_handle)
    where(deleted: false)
      .joins(:supplier, :product_type)
      .find_by(suppliers: { handle: supplier_handle }, product_types: { handle: product_type_handle })
  end

  # -----------------------------------------------------------------------------

end
