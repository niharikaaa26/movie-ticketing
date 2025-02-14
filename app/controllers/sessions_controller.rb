class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])  # Ensure User model has `has_secure_password`
      session[:user_id] = user.id  # Store user ID in session
      redirect_to root_path, notice: 'Logged in successfully!'
    else
      flash.now[:alert] = 'Invalid email or password'
      render :new
    end
  end

  def destroy
    session[:user_id] = nil  # Clear session on logout
    redirect_to root_path, notice: 'Logged out successfully!'
  end
end
