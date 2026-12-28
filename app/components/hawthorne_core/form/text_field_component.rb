class HawthorneCore::Form::TextFieldComponent < ViewComponent::Base
  # the most characters an email can have
  EMAIL_MAXLENGTH = 320

  # email: whether it's for an email: browsers offer to fill it in, phones show their email keyboard, and when it fails
  # (its error is streamed in), it's outlined in red with the cursor in it. it's still a text field, so our own message
  # shows for a typo rather than the browser's
  def initialize(form:, attribute:, label:, placeholder: nil, value: nil, disabled: false, required: false, autocomplete: :off, maxlength: 100, autofocus: false, data: nil, email: false)
    @form = form
    @attribute = attribute
    @label = label
    @placeholder = placeholder
    @value = value
    @disabled = disabled
    @required = required
    @autocomplete = autocomplete
    @maxlength = maxlength
    @autofocus = autofocus
    @data = data
    @email = email
    return unless email
    @autocomplete = :email
    @maxlength = EMAIL_MAXLENGTH
    @data = (data || {}).merge(invalid_on_error: true)
  end

  # -----------------------------------------------------------------------------

  # what only an email's field has
  def email_options = @email ? { inputmode: 'email', autocapitalize: 'none', spellcheck: false } : {}
end