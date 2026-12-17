class Drink < ApplicationRecord
  IMAGE_CONTENT_TYPES = %w[ image/jpeg image/png image/webp image/gif ].freeze
  MAX_IMAGE_SIZE = 5.megabytes

  has_one_attached :image

  has_many :cart_items, dependent: :destroy
  has_many :reviews
  has_and_belongs_to_many :users


  validates :price, :name, :volume, :barcode, presence: true
  validates :price, numericality: {greater_than: 0}
  validate :validate_image

  private
    def validate_image
      return unless image.attached?

      unless IMAGE_CONTENT_TYPES.include?(image.content_type)
        errors.add(:image, "must be a JPEG, PNG, WebP or GIF file")
      end

      if image.byte_size > MAX_IMAGE_SIZE
        errors.add(:image, "must be 5 MB or smaller")
      end
    end
end
