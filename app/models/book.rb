class Book < ApplicationRecord
  has_many :borrowings, dependent: :restrict_with_error
  has_many :borrowers, through: :borrowings, source: :user

  validates :title, :author, presence: true
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }

  # ISBN validations
  validates :isbn, presence: true, uniqueness: true
  validate :valid_isbn_format

  before_validation :normalize_isbn

  def available?
    inventory_count > 0
  end

  private

  def normalize_isbn
    # Remove hyphens, spaces, and other non-alphanumeric characters
    self.isbn = isbn.gsub(/[^0-9X]/i, "") if isbn.present?
  end

  def valid_isbn_format
    return if isbn.blank?

    clean_isbn = isbn.gsub(/[^0-9X]/i, "")

    case clean_isbn.length
    when 10
      # ISBN-10 validation
      unless clean_isbn.match?(/\A\d{9}[\dX]\z/) && valid_isbn_10?(clean_isbn)
        errors.add(:isbn, "is not a valid ISBN-10")
      end
    when 13
      # ISBN-13 validation
      unless clean_isbn.match?(/\A\d{13}\z/) && valid_isbn_13?(clean_isbn)
        errors.add(:isbn, "is not a valid ISBN-13")
      end
    else
      errors.add(:isbn, "must be a valid ISBN-10 or ISBN-13 format")
    end
  end

  def valid_isbn_10?(isbn)
    sum = 0
    isbn.chars.each_with_index do |char, i|
      if i == 9 && char.upcase == "X"
        sum += 10
      else
        sum += char.to_i * (10 - i)
      end
    end
    (sum % 11) == 0
  end

  def valid_isbn_13?(isbn)
    sum = 0
    isbn.chars.each_with_index do |char, i|
      if i.even?
        sum += char.to_i
      else
        sum += char.to_i * 3
      end
    end
    (sum % 10) == 0
  end
end
