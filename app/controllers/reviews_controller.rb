class ReviewsController < ApplicationController
  before_action :set_drink
  before_action :set_review, only: %i[ show edit update destroy ]

  def show
  end

  def new
    @review = @drink.reviews.build
  end

  def edit
  end

  def create
    @review = @drink.reviews.build(review_params)
    @review.author = Current.user

    if @review.save
      redirect_to @drink, notice: "Review was successfully created.", status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @review.update(review_params)
      redirect_to [@drink, @review], notice: "Review was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @review.destroy!
    redirect_to @drink, notice: "Review was successfully destroyed.", status: :see_other
  end

  private
    def set_drink
      @drink = Drink.find(params.expect(:drink_id))
    end

    def set_review
      @review = @drink.reviews.find(params.expect(:id))
    end

    def review_params
      params.expect(review: [ :comment, :rating ])
    end
end
