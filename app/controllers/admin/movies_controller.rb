module Admin
  class MoviesController < ApplicationController
    before_action :set_movie, only: %i[ show edit update destroy ]
    before_action :authorize_admin  # Yet to add restrict access to admin only

    # GET /admin/movies
    def index
      @movies = Movie.all
    end

    # GET /admin/movies/1
    def show
    end

    # GET /admin/movies/new
    def new
      @movie = Movie.new
    end

    # GET /admin/movies/1/edit
    def edit
    end

    # POST /admin/movies
    def create
      @movie = Movie.new(movie_params)

      if @movie.save
        redirect_to admin_movie_path(@movie), notice: 'Movie created successfully.'
      else
        render :new
      end
    end

    # PATCH/PUT /admin/movies/1
    def update
      if @movie.update(movie_params)
        redirect_to admin_movie_path(@movie), notice: 'Movie updated successfully.'
      else
        render :edit
      end
    end

    # DELETE /admin/movies/1
    def destroy
      @movie.destroy
      redirect_to admin_movies_path, notice: 'Movie deleted successfully.'
    end

    private
    # Use callbacks to share common setup or constraints between actions.
    def set_movie
      @movie = Movie.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def movie_params
      params.require(:movie).permit(:title, :genre, :duration, :language, :rating, :release_date)
    end

    # Admin Authorization (optional)
    def authorize_admin
      redirect_to root_path unless current_user.admin?
    end
  end
end
