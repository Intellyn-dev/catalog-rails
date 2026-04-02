class PricingSyncWorker
  include Sidekiq::Worker
  sidekiq_options queue: :default, retry: 3

  def perform(product_id)
    product = Product.find_by(id: product_id)
    return unless product
    rules = product.pricing_rules.where(active: true)
    calculator = PricingCalculator.new
    rules.each do |rule|
      calculated = calculator.apply_discount(product, rule)
      Rails.logger.info "Product #{product_id} price with rule #{rule.id}: #{calculated}"
    end
  end
end
