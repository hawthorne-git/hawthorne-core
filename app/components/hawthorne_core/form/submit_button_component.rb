class HawthorneCore::Form::SubmitButtonComponent < ViewComponent::Base
  # submitting_text: what the button says while its form is being submitted (ex: 'Signing In…'); nil to leave it as is
  def initialize(form:, submit_button_text:, submitting_text: nil)
    @form = form
    @submit_button_text = submit_button_text
    @submitting_text = submitting_text
  end
end