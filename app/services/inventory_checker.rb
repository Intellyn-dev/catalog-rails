class InventoryChecker
  def initialize(threshold: 10)
    @threshold = threshold
  end

  def low_stock?(variant)
    variant.inventory_count < @threshold
  end

  def check_all(product)
    product.variants.select { |v| low_stock?(v) }.map(&:sku)
  end
end
