class DrinksController < ApplicationController
  before_action :set_drink, only: %i[ show edit update destroy add_to_cart ]

  def index
    @drinks = Drink.with_attached_image.load
    @favorite_drink_ids = Current.user.drink_ids.to_set
  end

  def show
    @favorited = Current.user.drinks.exists?(@drink.id)
    @reviews = @drink.reviews.includes(:author)
  end

  def new
    @drink = Drink.new
  end

  def edit
  end

  def create
    @drink = Drink.new(drink_params)

    if @drink.save
      redirect_to @drink, notice: "Drink was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @drink.update(drink_params)
      redirect_to @drink, notice: "Drink was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @drink.destroy!
    redirect_to drinks_path, notice: "Drink was successfully destroyed.", status: :see_other
  end

  def add_to_cart
    Current.session.user.cart.add_drink(@drink)
    redirect_to drinks_path, notice: "#{@drink.name} added to your cart.", status: :see_other
  end

  private
    def set_drink
      @drink = Drink.find(params.expect(:id))
    end

    def drink_params
      attributes = params.expect(drink: [ :name, :barcode, :price, :volume, :image ])
      attributes.delete(:image) if attributes[:image].blank?
      attributes
    end
end
