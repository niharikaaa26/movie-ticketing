class SessionsController < ApplicationController
  def create
    user = User.find_by(email: params[:email])

    if user&.valid_password?(params[:password])
      session[:user_id] = user.id  # Store user ID in sessions

      if user.is_admin?  # Check if the user is an admin
        redirect_to admin_dashboard_path, notice: 'Logged in successfully as Admin!'  # Redirect to the admin dashboard
      else
        redirect_to home_index_path, notice: 'Logged in successfully as User!'  # Redirect to the user dashboard
      end
    else
      flash.now[:alert] = 'Invalid email or password'
      render :new
    end
  end
end
