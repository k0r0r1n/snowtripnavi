class ReviewsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def new
    @review = Review.new
  end

  def create
    @review = current_user.reviews.build(review_params)

    if @review.save
      redirect_to reviews_path, notice: "レビューを投稿しました！"
    else
      render :new
    end
  end

  def index
    # 検索クエリが存在するかどうかを確認
    if params[:query].present?
      keyword = "%#{params[:query]}%"
      # スキー場名またはコメントで検索し、作成日降順で並べ替え
      @reviews = Review.where("resort_name LIKE ? OR comment LIKE ?", keyword, keyword).order(created_at: :desc)
    else
      # 検索クエリがない場合はすべてのレビューを作成日降順で表示
      @reviews = Review.all.order(created_at: :desc)
    end
  end

  private

  def review_params
    params.require(:review).permit(:resort_name, :visit_date, :experience_level, :companion_type, :rating, :comment, :image)
  end
end



