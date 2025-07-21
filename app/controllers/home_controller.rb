class HomeController < ApplicationController
  def root
    if Current.user&.admin?
      render "home/admin"
    else
      redirect_to borrowings_path
    end
  end
end
