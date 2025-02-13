class Show < ApplicationRecord
  belongs_to :movie

  validates :date, :time, :seats_available, :ticket_price, presence: true
  validates :seats_available, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :ticket_price, numericality: { greater_than_or_equal_to: 0 }
end
