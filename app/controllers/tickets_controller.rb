class TicketsController < ApplicationController
  before_action :authenticate_user!, only: [:create, :index, :show]

  def index
    @tickets = current_user.tickets
  end

  def show
    @ticket = Ticket.find(params[:id])
  end

  def new
    @ticket = Ticket.new
  end

  def create
    @show = Show.find(params[:show_id])

    if @show.movie.released? && @show.available?
      ticket = @show.tickets.create(user: current_user) # Assuming Devise for authentication
      @show.update(seats_available: @show.seats_available - 1)
      redirect_to show_path(@show), notice: "Ticket purchased successfully!"
    else
      redirect_to show_path(@show), alert: "Ticket purchase failed."
    end
  end

  def cancel
    @ticket = Ticket.find(params[:id])
    @ticket.update(status: 'Cancelled')
    redirect_to @ticket, notice: 'Ticket successfully cancelled.'
  end

  private

  def ticket_params
    params.require(:ticket).permit(:show_id, :user_id)
  end
end
