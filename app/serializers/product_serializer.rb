class ProductSerializer < ActiveModel::Serializer
  attributes :id, :name, :description, :base_price, :active, :created_at
  belongs_to :category
  has_many :variants
end
