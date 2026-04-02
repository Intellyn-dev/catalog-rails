Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :products do
        collection do
          delete :bulk_destroy
          post :pricing_apply, to: "pricing#apply"
        end
      end
      resources :categories
      resources :variants
    end
  end
  get "/health", to: proc { [200, {}, [{ status: "ok", service: "catalog-rails" }.to_json]] }
end
