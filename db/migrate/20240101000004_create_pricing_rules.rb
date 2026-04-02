class CreatePricingRules < ActiveRecord::Migration[7.1]
  def change
    create_table :pricing_rules do |t|
      t.references :product, null: false, foreign_key: true
      t.string :rule_type, null: false
      t.decimal :discount_amount, precision: 10, scale: 2, default: 0
      t.boolean :active, null: false, default: true
      t.timestamps
    end
  end
end
