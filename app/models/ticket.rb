class Ticket < ApplicationRecord
  belongs_to :user
  belongs_to :show

  validates :status, presence: true, inclusion: { in: ['Booked', 'Cancelled'] }
  validates :user_id, presence: true
  validates :show_id, presence: true

  # Define a method to generate a unique confirmation number
  before_create :generate_confirmation_number

  private

  def generate_confirmation_number
    self.confirmation_number = SecureRandom.hex(10) unless confirmation_number.present?
  end
end
