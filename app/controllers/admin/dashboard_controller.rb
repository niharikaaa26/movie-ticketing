class Admin::DashboardController < ApplicationController
  def index
    if current_user.username != "Admin"
      redirect_to root_path
    end
    if params[:search].present?
      # Search for tickets based on the movie title
      @tickets = Ticket.joins(:show => :movie)
                       .where("movies.title LIKE ?", "%#{params[:search]}%")
                       .includes(:user, :show)
    else
      @tickets = Ticket.includes(:user, :show).all
    end

    @shows = Show.all
    @users = User.all
  end
end
