class Admin::DashboardController < ApplicationController
  def index
    @shows = Show.includes(:movie).all
    @users = User.all
    @tickets = Ticket.includes(:user, :show).all  # Fetch all tickets with associated users
  end
end
