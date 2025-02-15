class Ticket < ApplicationRecord
  belongs_to :user
  belongs_to :show

  validates :confirmation_number, presence: true, uniqueness: true
  validates :status, presence: true, inclusion: { in: ['Booked', 'Cancelled'] }

  # Define a method to generate a unique confirmation number
  before_create :generate_confirmation_number

  private

  def generate_confirmation_number
    self.confirmation_number = SecureRandom.hex(10) unless confirmation_number.present?
  end
end
