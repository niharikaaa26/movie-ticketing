module Admin
class MoviesController < Admin::BaseController
  before_action :authenticate_admin!

  skip_before_action :verify_authenticity_token, only: [:destroy]
  def index
    @movies = Movie.all
  end

  def show
    @movie = Movie.find_by(id: params[:id])
    unless @movie
      redirect_to admin_movies_path, alert: "Movie not found."
    end
  end


  def new
    @movie = Movie.new
  end

  def create
    @movie = Movie.new(movie_params)
    if @movie.save
      redirect_to admin_movies_path, notice: "Movie created successfully."
    else
      render :new
    end
  end

  def edit
    @movie = Movie.find(params[:id])
  end

  def update
    @movie = Movie.find(params[:id])
    if @movie.update(movie_params)
      redirect_to admin_movies_path, notice: "Movie updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @movie = Movie.find(params[:id])
    @movie.destroy
    respond_to do |format|
      format.html { redirect_to admin_movies_path, notice: 'Movie was successfully deleted.' }
      format.json { head :no_content }
    end
  end



  private
  def set_movie
    @movie = Movie.find(params[:id])
  end
  def movie_params
    params.require(:movie).permit(:title, :release_date, :rating, :duration, :genre, :language)
  end
end

end
