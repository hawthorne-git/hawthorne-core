# a conversation with one of the chatbots (the Thread Advisor or the Site Guide), kept for customer support and to see
# who uses them. its Claude calls are the ai_generations with item_type = chat_type and item_id = chat_id, so its cost
# is always added up from those
class AiChat < ActiveRecordBaseLog

  include HawthorneCore::HasSiteId

  # -----------------------------------------------------------------------------

  self.table_name = 'ai_chats'
  self.primary_key = 'ai_chat_id'

  def id = ai_chat_id

  # -----------------------------------------------------------------------------

  has_many :ai_chat_messages, -> { order(:ai_chat_message_id) }, foreign_key: :ai_chat_id

  # -----------------------------------------------------------------------------

  # the Claude calls made to answer this chat
  def ai_generations = AiGeneration.where(item_type: chat_type, item_id: chat_id)

  # what the whole chat cost
  def total_cost = ai_generations.sum(:total_cost)

  # -----------------------------------------------------------------------------

  # saves a chat's message, starting the chat with its first one: chat_type and chat_id (as on its ai_generations),
  # sender and outcome (see AiChatMessage), note (extras, ex: the page asked from), and who's chatting, set when the
  # chat starts: employee_id, or user_id and user_session_token. nil when it couldn't be saved, since failing to save
  # doesn't fail the chat
  def self.save_message(chat_type:, chat_id:, sender:, text:, outcome: nil, note: nil, employee_id: nil, user_id: nil, user_session_token: nil)
    transaction do
      now = Time.current
      chat = create_with(employee_id:, user_id:, user_session_token:, last_message_at: now).find_or_create_by!(chat_type:, chat_id:)
      chat.update!(last_message_at: now)
      chat.ai_chat_messages.create!(sender:, text:, outcome:, note:)
    end
  rescue => e
    CapturedException.log(location: 'AiChat.save_message', note: { chat_type:, chat_id:, sender: }, e:)
    nil
  end

  # -----------------------------------------------------------------------------

end
