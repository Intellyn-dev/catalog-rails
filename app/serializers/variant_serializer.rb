class VariantSerializer < ActiveModel::Serializer
  attributes :id, :sku, :color, :size, :price_modifier, :inventory_count
end
