class Product < ApplicationRecord
  belongs_to :category, optional: true
  has_many :variants, dependent: :destroy
  has_many :pricing_rules, dependent: :destroy

  validates :name, presence: true
  validates :base_price, numericality: { greater_than_or_equal_to: 0 }
  scope :active, -> { where(active: true) }

  def self.rebuild_search_index
    Rails.logger.info "Rebuilding search index for #{count} products"
    find_each do |product|
      SearchIndexWorker.perform_async(product.id)
    end
  end
end
