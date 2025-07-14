class Borrowing < ApplicationRecord
  belongs_to :user
  belongs_to :book

  attribute :borrowed_at, :datetime, default: -> { Time.current }

  scope :active, -> { where(returned_at: nil) }
  scope :returned, -> { where.not(returned_at: nil) }

  after_initialize :set_default_due_date, if: :new_record?
  after_create :decrement_inventory
  after_update :increment_inventory_on_return

  validates :borrowed_at, :due_date, presence: true
  validate :book_must_be_available, on: :create
  validate :no_active_borrowing, on: :create

  def overdue?
    self.returned_at.nil? && Time.now > self.due_date
  end

  private

  def set_default_due_date
    # Only set due_date if it hasn't been provided explicitly
    if self.due_date.blank?
      # Base due_date on borrowed_at if available (it will be, due to the attribute default)
      # or fall back to Time.current if for some reason borrowed_at wasn't set yet.
      base_time = self.borrowed_at || Time.current
      self.due_date = (base_time + 2.weeks).to_date
    end
    # Ensure borrowed_at is also set if it was somehow missed by `attribute` (less likely)
    self.borrowed_at ||= Time.current
  end

  def book_must_be_available
    if not book.available?
      errors.add(:book, "is out of stock")
    end
  end

  def no_active_borrowing
    active_user_ids = book.borrowings.active.map { |borrowing| borrowing.user_id }
    if active_user_ids.include? user.id
      errors.add(:base, "You have an active borrowing for #{book.title}")
    end
  end

  def decrement_inventory
    book.decrement!(:inventory_count)
  end

  def increment_inventory_on_return
    if saved_change_to_returned_at? && returned_at_before_last_save.nil?
      book.increment!(:inventory_count)
    end
  end
end
