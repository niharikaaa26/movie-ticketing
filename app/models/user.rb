class User < ApplicationRecord
  has_many :tickets, dependent: :destroy
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :OmniAuth
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable

  #has_secure_password  # Enables password encryption
  validates :username, :name, :email, :phone_number, :address, presence: true
  validates :email, uniqueness: true
  validates :credit_card, presence: true

    # Prevents storing real credit card numbers
    def masked_credit_card
      "**** **** **** " + credit_card[-4..-1]
    end



end
