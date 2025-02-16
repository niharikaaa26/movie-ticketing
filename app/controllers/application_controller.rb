class ApplicationController < ActionController::Base
  helper_method :admin_signed_in?

  def admin_signed_in?
    session[:admin_id].present?
  end
  protected

  def after_sign_in_path_for(resource)
    if resource.is_a?(Admin)
      admin_dashboard_path # Redirect admins to their dashboard
    else
      root_path # Redirect users to home
    end
  end
  def authenticate_admin!
    unless current_user&.is_admin?
      redirect_to new_admin_session_path, alert: "Access denied!"
    end
  end

end
