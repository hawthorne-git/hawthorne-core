module HawthorneCore::User::SignInOut
  extend ActiveSupport::Concern

  included do

    # -----------------------------------------------------------------------------

    # clear the users sign-in attributes
    def clear_sign_in_attrs = user_site.clear_sign_in_attrs

    # set the users sign-in attributes
    def set_sign_in_attrs = user_site.set_sign_in_attrs

    # -----------------------------------------------------------------------------

    # sign-in the user
    def sign_in(user_session_token:, keep_signed_in:)

      # log the sign-in and clear the sign-in attributes
      HawthorneCore::UserAction::Log.sign_in(user_id:)
      clear_sign_in_attrs

      # verify the users email, if not done prior
      update(email_verified: true) unless email_verified?

      # attach the user to their session
      HawthorneCore::UserSession.find_by(token: user_session_token)&.update(user_id:)

      # determine if this is the users first sign-in on this site
      first_sign_in_on_site =  HawthorneCore::UserSite.first_sign_in?(user_id:)

      # capture the users site sign-in ...
      # this is a record for each user / site that captures the users first sign-in, last sign-in, #sign-ins, and if they should be kept as signed in
      HawthorneCore::UserSite.sign_in(user_id:, keep_signed_in:)

      # create the user a stripe customer account, if not done prior
      HawthorneCore::Stripe::CreateCustomerJob.perform_later(user_id:) unless stripe_customer?

      # if this is the users first sign-in (on site) ... send the user a welcome email
      HawthorneCore::Email::SendWelcomeEmailJob.perform_later(user_id:) if first_sign_in_on_site

    end
    def self.sign_in(user_id:, user_session_token:, keep_signed_in:) = find_by(user_id:).sign_in(user_session_token:, keep_signed_in:)

    # -----------------------------------------------------------------------------

    # log that the user signed-out ... of only the browser they signed-out from (see SessionController#sign_out)
    def self.sign_out(user_id:) = HawthorneCore::UserAction::Log.sign_out(user_id:)

    # -----------------------------------------------------------------------------

  end

end