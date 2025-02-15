class Admin::TicketsController < ApplicationController
  def index
    @tickets = Ticket.all
  end
  def new
    @ticket = Ticket.new
  end
  def create
    @ticket = Ticket.new(ticket_params)

    if @tickets.save
      redirect_to admin_tickets_path, notice: 'Ticket created successfully.'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @tickets.update(ticket_params)
      redirect_to admin_tickets_path, notice: 'Ticket updated successfully.'
    else
      render :edit
    end
  end


  def destroy
    @ticket = Ticket.find(params[:id])
    @ticket.destroy
    redirect_to admin_tickets_path, notice: "Ticket deleted successfully."
  end

  private

  def set_tickets
    @tickets = Ticket.find(params[:id])
  end

  def ticket_params
    params.require(:ticket).permit(:user_id, :show_id, :confirmation_number, :status)
  end
  def set_ticket
    @ticket = Ticket.find(params[:id])
  end

end
