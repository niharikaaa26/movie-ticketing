class User < ApplicationRecord
  has_secure_password

  validates :username, presence: true, uniqueness: true
  validates :password, presence: true, uniqueness: true
  validates :name, presence: true, uniqueness: false
  validates :email, presence: true, uniqueness: true
  validates :phone_number, presence: true
  validates :address, presence: true
  validates :credit_card, presence: true

  # Associations
  has_many :bookings
  has_many :tickets, dependent: :destroy
end
