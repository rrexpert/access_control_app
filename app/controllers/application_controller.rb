class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  include Pundit
  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def user_not_authorized
    flash[:alert] = "You are not authorized to perform this action."
    redirect_to(request.referrer || root_path)
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:date_of_birth, :parental_consent_checkbox])
    devise_parameter_sanitizer.permit(:account_update, keys: [:date_of_birth, :parental_consent_checkbox])
  end
end
