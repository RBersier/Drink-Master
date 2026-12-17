class FavoritesController < ApplicationController
  before_action :set_drink, only: %i[create destroy]

  def index
    @drinks = Current.user.drinks.with_attached_image.distinct.order(:name, :id).load
  end

  def create
    drinks = Current.user.drinks
    drinks << @drink unless drinks.exists?(@drink.id)

    redirect_to return_destination, notice: "Added to favorites.", status: :see_other
  end

  def destroy
    Current.user.drinks.delete(@drink)

    redirect_to return_destination, notice: "Removed from favorites.", status: :see_other
  end

  private

  def return_destination
    case params[:from]
    when "catalog" then drinks_path
    when "favorites" then favorites_path
    else @drink
    end
  end

  def set_drink
    @drink = Drink.find(params.expect(:drink_id))
  end
end