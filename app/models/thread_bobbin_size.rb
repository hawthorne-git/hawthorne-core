class ThreadBobbinSize < ActiveRecordBaseApp

  include HawthorneCore::CanBeSoftDeleted

  has_paper_trail versions: { class_name: 'Version' }

  normalizes :handle, with: ->(handle) { handle.strip }

  validates :handle, presence: true
  # a size's name is unique, not case sensitive (the same as the unique index on lower(handle))
  validates :handle, uniqueness: { case_sensitive: false }, if: -> { handle.present? }

  # the prewound bobbin packages of this size
  has_many :thread_line_packages

  # -----------------------------------------------------------------------------

  self.table_name = 'thread_bobbin_sizes'
  self.primary_key = 'thread_bobbin_size_id'

  def id = thread_bobbin_size_id

  # -----------------------------------------------------------------------------

  # its name with its other names (ex: "Class 15 (A, SA156, 15J, Style 15)"), or its name alone without any
  def display_name = also_known_as.present? ? "#{handle} (#{also_known_as})" : handle

  # -----------------------------------------------------------------------------

end
