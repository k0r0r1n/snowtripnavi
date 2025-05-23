class UsersController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = current_user
    @my_reviews = current_user.reviews.order(created_at: :desc)
  end
end
