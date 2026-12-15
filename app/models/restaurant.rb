class Restaurant < ApplicationRecord
  has_many :lines, dependent: :destroy
  has_many :dishes, through: :lines

  validates :name, presence: true, uniqueness: true
end
