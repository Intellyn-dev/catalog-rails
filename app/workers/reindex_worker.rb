class ReindexWorker
  include Sidekiq::Worker
  sidekiq_options queue: :default, retry: 3

  def perform
    Product.reindex_all
  end
end
