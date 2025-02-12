class Ticket < ApplicationRecord
  belongs_to :user
  belongs_to :show
  validates :confirmation_number, :status, presence: true
end
