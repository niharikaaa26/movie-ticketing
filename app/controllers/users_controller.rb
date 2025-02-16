class UsersController < ApplicationController
  before_action :set_user, only: %i[show edit update destroy]
  # before_action :authenticate_user!
  # before_action :correct_user, only: %i[show edit update destroy]

  def show
    redirect_to root_path unless current_user == @user
  end

  def tickets
    @user = User.find(params[:id])
    @tickets = @user.tickets.includes(:show) # Fetch tickets with show details
  end
  
  def new
    @user = User.new
  end

  def edit
  end

  def create
    @user = User.new(user_params)

    # @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      redirect_to home_index_path, notice: "Account created successfully!"
    else
      flash[:alert] = @user.errors.full_messages.join(", ")
      render :new
    end

    # respond_to do |format|
    #   if @user.save
    #     format.html { redirect_to @user, notice: "User was successfully created." }
    #     format.json { render :show, status: :created, location: @user }
    #   else
    #     format.html { render :new }
    #     format.json { render json: @user.errors, status: :unprocessable_entity }
    #   end
    # end
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: "Profile was successfully updated."
    else
      render :edit
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to users_path, status: :see_other, notice: "User was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
    redirect_to root_path, alert: "User not found" unless @user
  end

  def correct_user
    redirect_to root_path, alert: "Access denied!" unless @user == current_user
  end

  def user_params
    params.require(:user).permit(
      :name, :email, :phone_number, :address, :username, :password, :password_confirmation, :credit_card)
  end
end
