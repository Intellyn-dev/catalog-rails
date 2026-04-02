class Api::V1::PricingController < ApplicationController
  def apply
    product = Product.find(params[:product_id])
    rule = PricingRule.find(params[:rule_id])
    calculator = PricingCalculator.new
    final_price = calculator.apply_discount(product, rule)
    render json: { product_id: product.id, final_price: final_price }
  end
end
