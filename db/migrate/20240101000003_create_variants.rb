class CreateVariants < ActiveRecord::Migration[7.1]
  def change
    create_table :variants do |t|
      t.references :product, null: false, foreign_key: true
      t.string :sku, null: false
      t.string :color
      t.string :size
      t.decimal :price_modifier, precision: 10, scale: 2, default: 0
      t.integer :inventory_count, default: 0
      t.timestamps
    end
    add_index :variants, :sku, unique: true
  end
end
