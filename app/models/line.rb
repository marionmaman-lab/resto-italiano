class Line < ApplicationRecord
  belongs_to :dish
  belongs_to :restaurant

  validates :price, presence: true, numericality: {greater_than: 0 }
  validates :dish_id, uniqueness: { scope: :restaurant_id }
end
