class ThreadShadeCardColor < ActiveRecordBaseApp

  has_paper_trail versions: { class_name: 'Version' }

  # a color is on a card once (the same as the unique constraint on the card and color)
  validates :thread_color_id, uniqueness: { scope: :thread_shade_card_id }
  validates :order_nbr, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  belongs_to :thread_shade_card
  belongs_to :thread_color

  # -----------------------------------------------------------------------------

  self.table_name = 'thread_shade_card_colors'
  self.primary_key = 'thread_shade_card_color_id'

  def id = thread_shade_card_color_id

  # -----------------------------------------------------------------------------

end
