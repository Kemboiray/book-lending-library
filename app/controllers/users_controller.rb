class UsersController < ApplicationController
  def index
    @users = authorize User.member
  end

  def borrowings
    user = authorize User.find(params.expect(:user_id))
    @borrowings = user.borrowings.active
  end
end
