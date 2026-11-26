class Drink < ApplicationRecord
  has_many :cart_items, dependent: :destroy
  has_many :reviews

  validates :price, :name, :volume, :barcode, presence: true
  validates :price, numericality: {greater_than: 0}

end
