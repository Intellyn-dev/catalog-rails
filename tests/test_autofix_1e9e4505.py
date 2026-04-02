require 'minitest/autorun'
require_relative 'app/services/pricing_calculator'

# Stub classes to simulate Product and DiscountRule without Rails/ActiveRecord
Product = Struct.new(:base_price)
DiscountRule = Struct.new(:discount_amount)

class TestPricingCalculatorZeroBasePrice < Minitest::Test
  # Verifies the fix for ZeroDivisionError when product.base_price is 0.
  # The fix adds an early return of 0 when base_price is 0, which is a valid
  # value per the Product model's validation (greater_than_or_equal_to: 0).

  def setup
    @calculator = PricingCalculator.new
  end

  def test_apply_discount_returns_zero_when_base_price_is_zero
    product = Product.new(0)
    rule = DiscountRule.new(10)
    result = @calculator.apply_discount(product, rule)
    assert_equal 0, result, "Expected apply_discount to return 0 when base_price is 0"
  end

  def test_apply_discount_does_not_raise_when_base_price_is_zero
    product = Product.new(0)
    rule = DiscountRule.new(5)
    assert_silent do
      @calculator.apply_discount(product, rule)
    end
  end

  def test_apply_discount_normal_case_still_works
    product = Product.new(100)
    rule = DiscountRule.new(20)
    result = @calculator.apply_discount(product, rule)
    assert_equal 80, result, "Expected a 20% discount on base_price 100 to yield 80"
  end

  def test_bulk_apply_handles_zero_base_price_product
    products = [Product.new(0), Product.new(100), Product.new(50)]
    rule = DiscountRule.new(10)
    results = @calculator.bulk_apply(products, rule)
    assert_equal 3, results.length
    assert_equal 0, results[0], "Expected 0 for zero base_price product"
    assert_equal 90, results[1], "Expected 90 for 100 base_price with 10 discount"
    assert_equal 40, results[2], "Expected 40 for 50 base_price with 10 discount"
  end

  def test_apply_discount_with_zero_base_price_and_zero_discount_amount
    product = Product.new(0)
    rule = DiscountRule.new(0)
    result = @calculator.apply_discount(product, rule)
    assert_equal 0, result, "Expected 0 when both base_price and discount_amount are 0"
  end
end