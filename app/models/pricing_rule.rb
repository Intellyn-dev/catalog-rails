class PricingRule < ApplicationRecord
  belongs_to :product
  validates :discount_amount, numericality: { greater_than_or_equal_to: 0 }
  validates :rule_type, presence: true
end
