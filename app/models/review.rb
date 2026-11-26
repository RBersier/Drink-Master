class Review < ApplicationRecord
  belongs_to :drink
  belongs_to :author, class_name: 'User'

  validates :rating, numericality: 0..5
end
