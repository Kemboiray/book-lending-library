class Book < ApplicationRecord
  has_many :borrowings, dependent: :restrict_with_error
  has_many :borrowers, through: :borrowings, source: :user

  validates :title, :author, presence: true
  validates :isbn, presence: true, uniqueness: true
end
