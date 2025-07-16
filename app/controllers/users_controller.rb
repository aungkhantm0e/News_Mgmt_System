class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user=User.new(user_params)
    if@user.save
      session[:user_id]=@user.id
      redirect_to login_path, notice: "Welcome, you've signed up successfully."
    else
      redirect_to :action => 'new', notice: "Something went wrong."
    end
  end

  private

  def user_params
    params.require(:user).permit(:email,:password,:password_confirmation)
  end
end
