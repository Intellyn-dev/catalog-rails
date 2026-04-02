class PricingCalculator
  def apply_discount(product, rule)
    discount_pct = rule.discount_amount / product.base_price * 100
    product.base_price - (product.base_price * discount_pct / 100)
  end

  def bulk_apply(products, rule)
    products.map { |p| apply_discount(p, rule) }
  end
end
