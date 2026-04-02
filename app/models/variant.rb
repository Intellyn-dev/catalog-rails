class Variant < ApplicationRecord
  belongs_to :product
  validates :sku, presence: true, uniqueness: true
  validates :price_modifier, numericality: true
end
