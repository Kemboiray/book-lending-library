class UsersController < ApplicationController
  allow_unauthenticated_access only: [ :new, :create ]

  def index
    @users = authorize User.member
  end

  def borrowings
    user = User.find(params.expect(:user_id))
    authorize user
    @borrowings = user.borrowings.active
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      start_new_session_for @user
      redirect_to root_path, notice: "Sign up successful!"
    else
      redirect_to new_user_path, alert: @user.errors.full_messages.join("\n")
    end
  end

  private

  def user_params
    params.expect(user: [ :email_address, :password, :password_confirmation ])
  end
end
