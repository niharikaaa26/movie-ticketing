# app/controllers/admin/shows_controller.rb
module Admin
  class ShowsController < Admin::BaseController
    before_action :set_show
    before_action :set_movies, only: [:new, :edit]

  def index
    @shows = Show.includes(:movie).all
  end

  def show
    @show = Show.find_by(id: params[:id])
    unless @show
      redirect_to admin_shows_path, alert: "Movie not found."
    end
  end

  def new
    @show = Show.new
  end

  def create
    @show = Show.new(show_params)
    if @show.save
      redirect_to admin_shows_path, notice: 'Show created successfully.'
    else
      render :new
    end
  end

  def edit
  end


    def update
    if @show.update(show_params)
      redirect_to admin_shows_path, notice: 'Show updated successfully.'
    else
      render :edit
    end
  end

  def destroy
    @show.destroy
    redirect_to admin_shows_path, notice: 'Show deleted successfully.'
  end

  private

  def set_show
    @show = Show.find(params[:id])
  end

  def set_movies
    @movies = Movie.all
  end

  def show_params
    params.require(:show).permit(:movie_id, :date, :time, :seats_available, :ticket_price)
  end
end
end
