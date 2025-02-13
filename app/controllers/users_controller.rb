class UsersController < ApplicationController
  before_action :set_user, only: %i[show edit update]
  before_action :authenticate_user!
  before_action :correct_user, only: %i[show edit update]

  private

  def correct_user
    @user = User.find(params[:id])
    redirect_to root_path, alert: "Access denied!" unless @user == current_user
  end

  def show
    redirect_to root_path unless current_user == @user
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: "Profile was successfully updated."
    else
      render :edit
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :phone_number, :address)
  end
end
