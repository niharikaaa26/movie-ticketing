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
    @show = Show.find(ticket_params[:show_id])
    @ticket = current_user.tickets.new(ticket_params.merge(status: 'Booked'))

    if @ticket.save
      redirect_to @ticket, notice: 'Ticket successfully booked!'
    else
      render :new, alert: 'There was an error booking your ticket.'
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
