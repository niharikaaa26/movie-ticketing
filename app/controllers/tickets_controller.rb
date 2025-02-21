class TicketsController < ApplicationController
  before_action :authenticate_user!, only: [:create, :index, :show]
  before_action :set_ticket, only: [:destroy]

  def index
    @tickets = current_user.tickets
  end

  def show
    @ticket = Ticket.find(params[:id])
  end

  def new
    @ticket = Ticket.new
  end

  def update
    @ticket = Ticket.find(params[:id])
    if @ticket.update(ticket_params)
      redirect_to @ticket, notice: "Ticket successfully updated."
    else
      render :edit, alert: "Failed to update ticket."
    end
  end


  def create
    @show = Show.find(params[:show_id])
    quantity = params[:quantity].to_i
  
    if @show.movie.released? && @show.available? && @show.seats_available >= quantity
      Ticket.transaction do
        quantity.times do
          ticket = @show.tickets.new(user: current_user, status: 'Booked')
  
          # Generate unique confirmation number
          begin
            ticket.confirmation_number = SecureRandom.hex(10)
          end while Ticket.exists?(confirmation_number: ticket.confirmation_number)
  
          ticket.save!
        end
  
        # Deduct seats from the show
        @show.update!(seats_available: @show.seats_available - quantity)
      end
  
      redirect_to show_path(@show), notice: "#{quantity} ticket(s) purchased successfully!"
    else
      redirect_to show_path(@show), alert: "Not enough tickets available."
    end
  end

  def edit
    @ticket = Ticket.find(params[:id])
  end

  def destroy
    show = @ticket.show

    if @ticket.destroy
      # Update available seats in the show
      show.update(seats_available: show.seats_available + 1)

      flash[:notice] = "Ticket canceled successfully."
    else
      flash[:alert] = "Failed to cancel ticket."
    end

    if current_user.username == "Admin"
      redirect_to admin_dashboard_path
    else
        redirect_to tickets_user_path(current_user)
    end
  end

  def cancel
    @ticket = Ticket.find(params[:id])
    @ticket.update(status: 'Cancelled')
    show = @ticket.show
    show.update(seats_available: show.seats_available + 1)
    redirect_to tickets_user_path(current_user), notice: 'Ticket successfully cancelled.'
  end

  private

  def set_ticket
    @ticket = Ticket.find(params[:id])
  end




  private

  def ticket_params
    params.require(:ticket).permit(:show_id, :user_id)
  end
end
