class HomeController < ApplicationController
  def redirect_root
    if Current.user&.admin?
      redirect_to books_path
    else
      redirect_to borrowings_path
    end
  end
end
