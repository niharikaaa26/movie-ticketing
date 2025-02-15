module Admin
class TicketsController < Admin::BaseController
  before_action :set_ticket, only: [:show,:edit, :update, :destroy]

  def index
    @tickets = Ticket.all.includes(:user, show: :movie)
  end

  def new
    @ticket = Ticket.new
  end

  def create
    @ticket = Ticket.new(ticket_params)
    if @ticket.save
      redirect_to admin_tickets_path, notice: 'Ticket created successfully.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @ticket.update(ticket_params)
      redirect_to admin_tickets_path, notice: 'Ticket updated successfully.'
    else
      render :edit
    end
  end

  def destroy
    @ticket.destroy
    redirect_to admin_tickets_path, notice: "Ticket deleted successfully."
  end

  def show
    @ticket = Ticket.find_by(id: params[:id])
    unless @ticket
      redirect_to admin_tickets_path, alert: "Ticket not found."
    end
  end


  private

  def set_ticket
    @ticket = Ticket.find(params[:id])
  end

  def ticket_params
    params.require(:ticket).permit(:user_id, :show_id, :confirmation_number, :status)
  end
end
end
