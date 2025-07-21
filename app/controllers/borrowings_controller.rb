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

  def search
    user = User.find_by(email_address: params.expect(:email_address))
    if user and user.member?
      # authorize user
      redirect_to user_borrowings_path(user)
    else
      redirect_to root_path, alert: "Could not find a user matching the provided email address :("
    end
  end

  def clear
    if @borrowing.update(returned_at: Time.current)
      redirect_to user_borrowings_path(@borrowing.user), notice: "Borrowing record for '#{@borrowing.book.title}' has been successfully cleared."
    else
      redirect_to user_borrowings_path(@borrowing.user), alert: "Unable to clear record. Please try again."
    end
  end

  private
    def set_borrowing
      @borrowing = Borrowing.find(params.expect(:id))
    end
end
