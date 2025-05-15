class SnowtripnavisController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @reviews = Review.all # デフォルトではすべてのレビューを表示

    if params[:search].present?
      search = params[:search]
      @reviews = Review.where("resort_name LIKE ? OR comment LIKE ?", "%#{search}%", "%#{search}%")
    end
  end

  def new
    @review = Review.new
  end

  def create
    @review = current_user.reviews.new(review_params)
    if @review.save
      redirect_to action: :index
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def review_params
    params.require(:review).permit(
      :resort_name, :visit_date, :experience_level, :with_who,
      :good_points, :warnings, :rating, :comment, :image
    )
  end
end