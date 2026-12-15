class Dish < ApplicationRecord
  has_many :lines, dependent: :restrict_with_error
  has_many :restaurants, through: :lines

  CATEGORY = %w[antipasti pizze pasta dolci boissons]

  validates :name, presence: true, uniqueness: true
  validates :category, presence: true, inclusion: { in: CATEGORY }

end
