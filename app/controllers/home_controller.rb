class HomeController < ApplicationController
  def redirect_root
    if Current.user&.admin?
      redirect_to users_path
    else
      redirect_to borrowings_path
    end
  end
end
