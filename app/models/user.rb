class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_one :cart
  has_many :reviews, inverse_of: :author

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, format: URI::MailTo::EMAIL_REGEXP, uniqueness: true
  validates :password, length:  { minimum: 15 }

  # Override so that the first access will create it
  def cart
    super || with_lock { reload_cart || create_cart! }
  end
end
