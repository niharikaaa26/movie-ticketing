class AdminsController < ApplicationController
  before_action :set_admin, only: %i[edit update show]
  before_action :authenticate_admin!
  before_action :set_admin, only: [:show, :edit, :update, :destroy]
  before_action :check_admin_destroy, only: [:destroy]

    def index
      @admins = Admin.all
    end

    def show; end

    def new
      @admin = Admin.new
    end

    def create
      @admin = Admin.new(admin_params)
      if @admin.save
        redirect_to @admin, notice: 'Admin was successfully created.'
      else
        render :new
      end
    end

    def edit; end

    def update
      if @admin.update(admin_params)
        redirect_to @admin, notice: 'Admin profile was successfully updated.'
      else
        render :edit
      end
    end

    def destroy
      @admin.destroy
      redirect_to admins_url, notice: 'Admin was successfully deleted.'
    end

    private

    def set_admin
      #@admin = Admin.find(params[:id])
    end

    def admin_params
      params.require(:admin).permit(:username, :name, :email, :password, :password_confirmation)
    end

    def check_admin_destroy
      if @admin.username == email
        flash[:alert] = "Admin account cannot be deleted."
        redirect_to admins_path
      end
    end
  end

