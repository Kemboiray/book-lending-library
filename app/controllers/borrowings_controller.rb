class BorrowingsController < ApplicationController
  def index
    user = Current.user
    if user&.member?
      @borrowings = user.borrowings.active
    else
      render file: "#{Rails.root}/public/404.html", status: :not_found, layout: false
    end
  end
end
