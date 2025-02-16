class Admin::DashboardController < ApplicationController
  def index
    @shows = Show.includes(:movie).all
  end
end
