class ThreadShadeCard < ActiveRecordBaseApp

  include HawthorneCore::CanBeSoftDeleted

  has_paper_trail versions: { class_name: 'Version' }

  normalizes :handle, with: ->(handle) { handle.strip }

  validates :handle, presence: true
  # a card's name is unique within its brand, not case sensitive (the same as the unique index on lower(handle))
  validates :handle, uniqueness: { scope: :supplier_id, case_sensitive: false }, if: -> { handle.present? }

  belongs_to :supplier

  # its colors, in the card's order
  has_many :thread_shade_card_colors, -> { order(:order_nbr, :thread_shade_card_color_id) }
  has_many :thread_colors, through: :thread_shade_card_colors

  # the lines whose colors it shows (ex: Mettler Silk-Finish Cotton 28, 40, 50 and 60)
  has_many :thread_lines

  # -----------------------------------------------------------------------------

  self.table_name = 'thread_shade_cards'
  self.primary_key = 'thread_shade_card_id'

  def id = thread_shade_card_id

  # its brand then name (ex: "Mettler Silk-Finish Cotton")
  def display_name = "#{supplier.handle} #{handle}"

  # -----------------------------------------------------------------------------

end
