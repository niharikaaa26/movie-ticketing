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

    # Ensure the movie is released and the show is available
    if @show.movie.released? && @show.available?
      # Create a new ticket for the user and show
      ticket = @show.tickets.new(user: current_user, status: 'Booked')

      # Generate a unique confirmation_number
      begin
        ticket.confirmation_number = SecureRandom.hex(10)
      end while Ticket.exists?(confirmation_number: ticket.confirmation_number)

      # Save the ticket and update available seats
      if ticket.save
        @show.update(seats_available: @show.seats_available - 1)
        redirect_to show_path(@show), notice: "Ticket purchased successfully!"
      else
        redirect_to show_path(@show), alert: "Error purchasing ticket."
      end
    else
      redirect_to show_path(@show), alert: "Tickets are not available."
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
