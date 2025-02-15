module Admin
class UsersController < Admin::BaseController
  before_action :set_user, only: [:show, :edit, :update, :destroy]

  # Show all users
  def index
    @users = User.all
  end

  # Show a single user
  def show
  end

  # Admin creating a new user
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to admin_users_path, notice: 'User created successfully.'
    else
      render :new
    end
  end

  # Editing an existing user
  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to admin_users_path, notice: 'User updated successfully.'
    else
      render :edit
    end
  end

  # Deleting a user
  def destroy
    if @user.destroy
      flash[:notice] = "User was successfully deleted."
      redirect_to admin_users_path
    else
      flash[:alert] = "Failed to delete user."
      redirect_to admin_user_path(@user)
    end
  end
  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:username, :name, :email, :password, :password_confirmation, :phone_number, :address, :credit_card)
  end
end
end