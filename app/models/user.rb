class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  enum :role, { member: "member", admin: "admin" }

  has_many :borrowings, dependent: :restrict_with_error
  has_many :borrowed_books, through: :borrowings, source: :book

  validates :email_address, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
