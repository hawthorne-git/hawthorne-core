class HawthorneCore::Form::Attr::CodeTextFieldComponent < ViewComponent::Base

  # how many digits a code has (see HawthorneCore::User::CODE_RANGE)
  DIGITS = 6

  # asks password managers to leave the field alone, as their icon covers its last digit: 1password, bitwarden, dashlane,
  # lastpass, and proton pass
  PASSWORD_MANAGERS_IGNORE = { '1p-ignore': true, bwignore: true, 'form-type': 'other', lpignore: true, 'protonpass-ignore': true }.freeze

  def initialize(form:)
    @form = form
  end
end