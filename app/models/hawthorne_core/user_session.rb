class HawthorneCore::UserSession < ActiveRecordBaseLog

  include HawthorneCore::HasSiteId

  # -----------------------------------------------------------------------------

  self.table_name = 'user_sessions'
  self.primary_key = 'user_session_id'

  def id = user_session_id

  # -----------------------------------------------------------------------------

  # how long a browser keeps its session (as a cookie), and so its user signed in, since they last signed in or came back
  EXPIRES_IN = 90.days

  # -----------------------------------------------------------------------------

  # creates a record ... using the request
  def self.create_record(user_id, request)
    create!(
      token: SecureRandom.alphanumeric(30),
      user_id:,
      ip: request.headers['CF-Connecting-IP'].presence || request.remote_ip,
      http_referer: request.env['HTTP_REFERER'],
      http_user_agent: request.env['HTTP_USER_AGENT'],
      opening_url: request.fullpath
    )
  end

  # -----------------------------------------------------------------------------

  # determine if a record exists with this token
  def self.token_exists?(token) = exists?(token: token)

  # -----------------------------------------------------------------------------

end