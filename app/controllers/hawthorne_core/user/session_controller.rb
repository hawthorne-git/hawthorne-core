class HawthorneCore::User::SessionController < HawthorneCore::ApplicationController

  include HawthorneCore::Validation::Code,
          HawthorneCore::Validation::Session

  # -----------------------------------------------------------------------------

  # verify that the user is signed out prior to all action, except signing out
  before_action :user_signed_out?, except: [:sign_out]

  # -----------------------------------------------------------------------------

  # show the sign-in page ... also used for sign-up
  def sign_in_show

    @html_title = 'Sign-In'

  end

  # -----------------------------------------------------------------------------

  # sign-in the user
  def sign_in

    email = params[:email].to_s.strip.downcase
    keep_signed_in = params[:keep_signed_in]

    # verify that the email does not have a syntax error
    return render_email_syntax_error(email:) unless HawthorneCore::Helpers::Email.syntax_valid?(email:)

    # find (or create) the user
    # set the users sign-in attributes
    user = HawthorneCore::User.find_or_create(email:)
    user.set_sign_in_attrs

    # email the user their code
    HawthorneCore::Email::SendSignInCodeJob.perform_later(user_id: user.id)

    # redirect the user to verify their sign-in code
    redirect_to verify_sign_in_code_path(token: user.token, keep_signed_in:)

  end

  # -----------------------------------------------------------------------------

  # show the page for the user to verify their sign-in code
  def verify_code_show

    @token = token = params[:token]
    @keep_signed_in = params[:keep_signed_in].to_i

    # in the unexpected case where the user is not found, return back to the sign-in page
    return redirect_to_sign_in_when_user_not_found(method: 'verify_sign_in_code', token:) unless HawthorneCore::User.token_exists?(token:)

    # find the users email
    @email = HawthorneCore::User.active.where(token:).pick(:email)

    # noted on the page when the code was just resent
    @code_resent = flash[:code_resent]

    @html_title = 'Check Your Email'

  end

  # -----------------------------------------------------------------------------

  # resend the user their sign-in code
  def resend_code

    token = params[:token]
    keep_signed_in = params[:keep_signed_in]

    # in the unexpected case where the user is not found, return back to the sign-in page
    return redirect_to_sign_in_when_user_not_found(method: 'verify_sign_in_code', token:) unless HawthorneCore::User.token_exists?(token:)

    # find the user id by their token
    user_id = HawthorneCore::User.user_id_by_token(token:)

    # email the user their code
    HawthorneCore::Email::SendSignInCodeJob.perform_later(user_id:)

    # redirect the user to verify their code, noting that it was resent
    flash[:code_resent] = true
    redirect_to verify_sign_in_code_path(token:, keep_signed_in:)

  end

  # -----------------------------------------------------------------------------

  # verify the users sign-in code
  def verify_code

    token = params[:token]
    code = params[:code]
    keep_signed_in = params[:keep_signed_in].to_i

    # in the unexpected case where the user is not found, return back to the sign-in page
    return redirect_to_sign_in_when_user_not_found(method: 'verify_sign_in_code', token:) unless HawthorneCore::User.token_exists?(token:)

    # find the user id by their token
    user_id = HawthorneCore::User.user_id_by_token(token:)

    # find the users site record ... the sign-in code is specific to each site
    user_site = HawthorneCore::UserSite.find_by(user_id:, site_id:)

    # verify that the code is active, and matches
    return render_sign_in_code_inactive_error(user_site:) unless user_site.sign_in_code_active?
    return render_sign_in_code_not_match_error(user_site:, code:) unless user_site.sign_in_code_match?(code:)

    # the code is verified

    # sign-in the user
    HawthorneCore::User.sign_in(user_id:, user_session_token: cookies[:user_session_token], keep_signed_in:)

    # set the user into the session, and start the expiration of their browsers session over
    session[:user_id] = user_id
    set_user_session_cookie(token: cookies[:user_session_token]) if user_session?

    # redirect the user to view their account
    redirect_to account_path

  end

  # -----------------------------------------------------------------------------

  # sign-out the user
  def sign_out

    # log the sign-out
    HawthorneCore::User.sign_out(user_id:) if user_id

    # reset the session, and remove the browsers user session - which is attached to the user, and would sign them back in
    # the browser is given a new one on its next request, and the users other browsers stay signed in
    reset_session
    cookies.delete(:user_session_token)

    # redirect the user to the sites home page
    redirect_to('/')

  end

  # -----------------------------------------------------------------------------

end
