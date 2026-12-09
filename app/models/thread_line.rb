class ThreadLine < ActiveRecordBaseApp

  include HawthorneCore::CanBeSoftDeleted,
          HawthorneCore::HasToken

  has_paper_trail versions: { class_name: 'Version' }

  normalizes :handle, with: ->(handle) { handle.strip }

  validates :handle, presence: true
  # a line's name is unique within its brand, not case sensitive (the same as the unique index on lower(handle))
  validates :handle, uniqueness: { scope: :supplier_id, case_sensitive: false }, if: -> { handle.present? }

  belongs_to :supplier

  # the line the brand recommends in the bobbin with this one (ex: Aurifil 50wt for 80wt); may be itself or another
  # brand's line
  belongs_to :bobbin_thread_line, class_name: 'ThreadLine', optional: true

  # the shade card its colors are shown on, and sorted by (ex: Silk-Finish Cotton, for Mettler Silk-Finish Cotton 50);
  # none until it's set
  belongs_to :thread_shade_card, optional: true

  # the banner on its own page (an image of type Thread Line / Hero), and the smaller image on its supplier's page that
  # links to it (Thread Line / Tile, ex: on /aurifil-thread); none until they're uploaded
  belongs_to :hero_image, class_name: 'Image', foreign_key: :hero_image_id, optional: true
  belongs_to :tile_image, class_name: 'Image', foreign_key: :tile_image_id, optional: true

  attr_accessor :hero_image_file, :tile_image_file

  # the package sizes it comes in (ex: Small Spool, Large Spool, Cone)
  has_many :thread_line_packages, -> { order(:order_nbr, :handle) }

  # what it's good for (ex: Quilting, rated 3; Hand Quilting), as its brand recommends it
  has_many :thread_line_uses
  has_many :thread_uses, through: :thread_line_uses

  # -----------------------------------------------------------------------------

  self.table_name = 'thread_lines'
  self.primary_key = 'thread_line_id'

  def id = thread_line_id

  # the storefront url's path segment: the name for people / search engines, then the token, which does the lookup
  # (ex: 8wt-k7qm, at /aurifil-thread/8wt-k7qm). not to_param, which stays the id for the admin's routes
  def url_slug = "#{handle.parameterize}-#{token.downcase}"

  # -----------------------------------------------------------------------------

end
