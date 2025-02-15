class Show < ApplicationRecord
  belongs_to :movie
  has_many :tickets, dependent: :destroy
  validates :date, :time, :seats_available, :ticket_price, presence: true
  def available?
    seats_available.positive?
  end
end
