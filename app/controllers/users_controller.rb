class UsersController < ApplicationController
  before_action :authenticate_user!  # ensure only logged-in users can see their profile

  def show
    @user = current_user
    @posts = @user.posts.order(created_at: :desc)  # get all posts by this user
  end
end
