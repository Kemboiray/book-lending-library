class BorrowingsController < ApplicationController
  before_action :set_borrowing, only: %i[ clear ]
  def index
    user = Current.user
    if user&.member?
      @borrowings = user.borrowings.active
    else
      render file: "#{Rails.root}/public/404.html", status: :not_found, layout: false
    end
  end

  def clear
    @borrowing.update(returned_at: Time.current)
  end

  private
    def set_borrowing
      @borrowing = Borrowing.find(params.expect(:id))
    end
end
