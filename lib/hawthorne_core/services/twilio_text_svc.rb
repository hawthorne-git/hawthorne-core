# Twilio service - nothing sends a text message yet (ex: an order shipped); add a method for each message, with its
# message_type, that calls send_text_message
class HawthorneCore::Services::TwilioTextSvc

  # ----------------------------------------------------------------

  private

  # ----------------------------------------------------------------

  # create the twilio client (once)
  def self.client
    @client ||= Twilio::REST::Client.new(HawthorneCore::AppConfig.twilio_username, HawthorneCore::AppConfig.twilio_password)
  end

  # define the phone number to use when sending the text message
  def self.from_phone_number = HawthorneCore::AppConfig.twilio_us_phone_number

  # ----------------------------------------------------------------

  # send a text message
  def self.send_text_message(message_type:, user_id:, phone_number:, message:)

    # send the text message, via twilio
    result = send_twilio_text_message(
      from: from_phone_number,
      to: phone_number,
      body: message
    )

    # log the text message
    SentTextMessage.create!(
      user_id:,
      service: 'TWILIO',
      message_type:,
      from_phone_number:,
      to_phone_number: phone_number,
      message:,
      service_id: result[:sid],
      service_status: result[:status],
      exception_caught: !result[:success],
      exception_type: result[:exception_type],
      exception_code: result[:exception_code],
      exception_message: result[:exception_message]
    )

    # log the user action / exception (if caught)
    if result[:success]
      HawthorneCore::UserAction::Log.text_message_sent(user_id:, note: { message_type:, phone_number:, message:, twilio_message_id: result[:sid] })
    else
      HawthorneCore::UserAction::Log.text_message_sent_failure(user_id:, failure_reason: HawthorneCore::UserAction::FailureReason.exception_caught, note: { message_type:, phone_number:, message:, exception_message: result[:exception_message] })
      CapturedException.log(location: 'HawthorneCore::Services::TwilioTextSvc.send_text_message', note: { message_type:, user_id:, phone_number:, message: }, e: result[:exception])
    end

  end

  # ----------------------------------------------------------------

  # send the twilio text message
  def self.send_twilio_text_message(from:, to:, body:)

    # this sends the text message
    message = client.messages.create(
      from:,
      to:,
      body:,
      status_callback: HawthorneCore::AppConfig.twilio_callback_url
    )

    # return that the text message was successfully sent (specifically 'queued') ... this does not mean delivered
    { success: true, sid: message.sid, status: message.status }

  rescue Twilio::REST::RestError => e
    { success: false, exception_type: :twilio_error, exception: e, exception_code: e.code, exception_message: e.message }

  rescue Faraday::Error => e
    { success: false, exception_type: :network_error, exception: e, exception_message: e.message }

  rescue => e
    { success: false, exception_type: :unknown_error, exception: e, exception_message: e.message }

  end

  # ----------------------------------------------------------------

end