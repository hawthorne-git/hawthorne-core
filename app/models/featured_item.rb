class FeaturedItem < ActiveRecordBaseApp

  include HawthorneCore::CanBeSoftDeleted

  has_paper_trail versions: { class_name: 'Version' }

  # the kinds of thing an item can feature, each with its own id column (exactly one is set, the same as the check
  # constraint); a new kind adds a column, a belongs_to and an entry here
  KINDS = %w[product collection artist].freeze

  # a blank title or description is stored as nil (the same as the check constraints), so the item's own is shown
  normalizes :title, with: ->(title) { title.squish.presence }
  normalizes :description, with: ->(description) { description.strip.presence }

  validate :exactly_one_target
  validate :ends_after_starts
  validate :fits_placement

  # the placement whose list this item is in
  belongs_to :featured_placement
  belongs_to :product, optional: true
  belongs_to :collection, optional: true
  belongs_to :artist, optional: true

  # the kind picked on a form, before its id is set
  attr_writer :kind

  # -----------------------------------------------------------------------------

  self.table_name = 'featured_items'
  self.primary_key = 'featured_item_id'

  def id = featured_item_id

  # -----------------------------------------------------------------------------

  # active items within their schedule (a blank start shows right away, a blank end never stops), in list order
  scope :showing, ->(at = Time.current) {
    active
      .where('featured_items.starts_at IS NULL OR featured_items.starts_at <= ?', at)
      .where('featured_items.ends_at IS NULL OR featured_items.ends_at > ?', at)
      .order(:position, :featured_item_id)
  }

  # -----------------------------------------------------------------------------

  # what the item features (ex: 'product'), from the id that is set, else the kind picked on a form
  def kind = KINDS.find { |k| self["#{k}_id"].present? } || @kind.presence

  # the product, collection or artist featured
  def target = kind && public_send(kind)

  # where the item is in its schedule at a time: :scheduled (not started), :ended, or :showing
  def schedule_status(at = Time.current)
    return :scheduled if starts_at && starts_at > at
    return :ended if ends_at && ends_at <= at
    :showing
  end

  # -----------------------------------------------------------------------------

  private

  # exactly one of the kind id columns is set (the same as the check constraint)
  def exactly_one_target
    set = KINDS.count { |k| self["#{k}_id"].present? }
    errors.add(:base, 'Choose exactly one product, collection or artist') unless set == 1
  end

  # an end comes after its start (the same as the check constraint)
  def ends_after_starts
    return unless starts_at && ends_at
    errors.add(:ends_at, 'must be after the start') unless ends_at > starts_at
  end

  # an active item is what its placement accepts (see FeaturedPlacement#rule_error_for); checked when the item is saved,
  # not when a product's type changes later
  def fits_placement
    return if deleted? || featured_placement.nil?
    message = featured_placement.rule_error_for(self)
    errors.add(:base, message) if message
  end

end
