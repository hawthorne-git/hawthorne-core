class FeaturedPlacement < ActiveRecordBaseApp

  include HawthorneCore::CanBeSoftDeleted

  has_paper_trail versions: { class_name: 'Version' }

  normalizes :handle, with: ->(handle) { handle.squish }
  # a blank heading is stored as nil (the same as the check constraint), so nothing is shown
  normalizes :heading, with: ->(heading) { heading.squish.presence }
  # a blank kind is stored as nil: any kind is accepted
  normalizes :kind, with: ->(kind) { kind.strip.presence }

  validates :handle, presence: true
  # a placement's name is unique within its site, not case sensitive (the same as the unique index on site_id, lower(handle))
  validates :handle, uniqueness: { scope: :site_id, case_sensitive: false }, if: -> { handle.present? }
  # the same as the check constraints on kind and product_type_id
  validates :kind, inclusion: { in: ->(_) { FeaturedItem::KINDS } }, allow_nil: true
  validate :product_type_only_for_products
  validate :active_items_fit_rule

  # the site whose page shows this placement
  belongs_to :site
  # when set (kind is product), the only product type the placement accepts
  belongs_to :product_type, optional: true
  # the hand-picked items shown in this placement
  has_many :featured_items

  # -----------------------------------------------------------------------------

  self.table_name = 'featured_placements'
  self.primary_key = 'featured_placement_id'

  def id = featured_placement_id

  # -----------------------------------------------------------------------------

  # what the placement accepts, for display (ex: "Sewing Kit products", "Collections", "Anything")
  def accepts_label = kind ? accepts_phrase.upcase_first : 'Anything'

  # why an item can't be in this placement (ex: "Only Sewing Kit products can be featured here"), or nil when it can
  def rule_error_for(item)
    fits = if kind && item.kind && item.kind != kind
             false
           elsif product_type_id && item.product
             item.product.product_type_id == product_type_id
           else
             true
           end
    fits ? nil : "Only #{accepts_phrase} can be featured here"
  end

  # -----------------------------------------------------------------------------

  private

  # what the placement accepts, mid-sentence (ex: "Sewing Kit products", "collections"); for a placement with a kind
  def accepts_phrase = product_type ? "#{product_type.handle} products" : kind.pluralize

  # a product type narrows products only (the same as the check constraint)
  def product_type_only_for_products
    return if product_type_id.nil? || kind == 'product'
    errors.add(:product_type_id, 'can only be set when the placement accepts products')
  end

  # the rule can't be narrowed while active items would break it; they are removed or changed first
  def active_items_fit_rule
    return unless persisted? && (kind_changed? || product_type_id_changed?)
    misfits = featured_items.active.includes(:product).count { |item| rule_error_for(item) }
    return if misfits.zero?
    errors.add(:base, "#{misfits} active #{misfits == 1 ? 'item doesn\'t' : 'items don\'t'} fit what the placement accepts; remove or change #{misfits == 1 ? 'it' : 'them'} first")
  end

end
