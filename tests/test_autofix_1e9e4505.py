require 'minitest/autorun'
require_relative 'app/services/pricing_calculator'

# Verify the fix for ZeroDivisionError when product.base_price is 0.
# The fix adds a guard clause: `return 0 if product.base_price == 0`
# so that apply_discount does not attempt division by zero.

Product = Struct.new(:base_price)
DiscountRule = Struct.new(:discount_amount)

class TestPricingCalculatorZeroPriceFix < Minitest::Test
  def setup
    @calculator = PricingCalculator.new
  end

  def test_apply_discount_returns_zero_when_base_price_is_zero
    product = Product.new(0.0)
    rule = DiscountRule.new(10.0)
    result = @calculator.apply_discount(product, rule)
    assert_equal 0, result,
      "Expected apply_discount to return 0 for a product with base_price of 0"
  end

  def test_apply_discount_does_not_raise_for_zero_base_price
    product = Product.new(0.0)
    rule = DiscountRule.new(5.0)
    assert_silent do
      @calculator.apply_discount(product, rule)
    end
  end

  def test_apply_discount_normal_price_still_works
    product = Product.new(100.0)
    rule = DiscountRule.new(20.0)
    result = @calculator.apply_discount(product, rule)
    assert_equal 80.0, result,
      "Expected apply_discount to return 80.0 for base_price=100.0 and discount_amount=20.0"
  end

  def test_bulk_apply_handles_zero_price_product
    products = [Product.new(0.0), Product.new(50.0), Product.new(200.0)]
    rule = DiscountRule.new(10.0)
    results = @calculator.bulk_apply(products, rule)
    assert_equal 3, results.length
    assert_equal 0, results[0],
      "Expected 0 for zero-price product"
    assert_equal 40.0, results[1],
      "Expected 40.0 for base_price=50.0 with discount_amount=10.0"
    assert_equal 190.0, results[2],
      "Expected 190.0 for base_price=200.0 with discount_amount=10.0"
  end

  def test_apply_discount_with_integer_zero_base_price
    product = Product.new(0)
    rule = DiscountRule.new(15.0)
    result = @calculator.apply_discount(product, rule)
    assert_equal 0, result,
      "Expected apply_discount to return 0 for integer base_price of 0"
  end
end