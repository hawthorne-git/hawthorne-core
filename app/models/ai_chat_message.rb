# one message of an AiChat: what the person typed, or what the chatbot replied
class AiChatMessage < ActiveRecordBaseLog

  # who wrote it: the customer or employee, or the chatbot (mirrors ai_chat_messages_ck_sender in the log DB)
  USER = 'USER'.freeze
  CHATBOT = 'CHATBOT'.freeze

  # how a chatbot message came about: an answer, or why there wasn't one
  ANSWERED = 'ANSWERED'.freeze
  OFF_TOPIC = 'OFF TOPIC'.freeze
  LIMIT_REACHED = 'LIMIT REACHED'.freeze
  ERROR = 'ERROR'.freeze

  # -----------------------------------------------------------------------------

  self.table_name = 'ai_chat_messages'
  self.primary_key = 'ai_chat_message_id'

  def id = ai_chat_message_id

  # -----------------------------------------------------------------------------

  belongs_to :ai_chat, foreign_key: :ai_chat_id

  # -----------------------------------------------------------------------------

end
