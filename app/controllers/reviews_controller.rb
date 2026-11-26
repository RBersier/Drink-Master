class ReviewsController < ApplicationController
  before_action :set_drink
  before_action :set_review, only: %i[ show edit update destroy ]

  # GET /drinks/:drink_id/reviews/:id
  def show
  end

  # GET /drinks/:drink_id/reviews/new
  def new
    @review = @drink.reviews.build
  end

  # GET /drinks/:drink_id/reviews/:id/edit
  def edit
  end

  # POST /drinks/:drink_id/reviews
  def create
    @review = @drink.reviews.build(review_params)
    @review.author = Current.user

    if @review.save
      redirect_to @drink, notice: "Review was successfully created.", status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  # PATCH/PUT /drinks/:drink_id/reviews/:id
  def update
    if @review.update(review_params)
      redirect_to [@drink, @review], notice: "Review was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  # DELETE /drinks/:drink_id/reviews/:id
  def destroy
    @review.destroy!
    redirect_to @drink, notice: "Review was successfully destroyed.", status: :see_other
  end

  private
    def set_drink
      @drink = Drink.find(params.expect(:drink_id))
    end

    # Use callbacks to share common setup or constraints between actions.
    def set_review
      @review = @drink.reviews.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def review_params
      params.expect(review: [ :comment, :rating ])
    end
end
