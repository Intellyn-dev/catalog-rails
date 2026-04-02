class ApplicationController < ActionController::API
  before_action :authenticate_user!

  private

  def authenticate_user!
    token = request.headers["Authorization"]&.split(" ")&.last
    unless token == ENV.fetch("API_TOKEN", "catalog-secret-token")
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end

  def require_admin!
    admin_token = request.headers["X-Admin-Token"]
    unless admin_token == ENV.fetch("ADMIN_TOKEN", "catalog-admin-token")
      render json: { error: "Forbidden" }, status: :forbidden
    end
  end
end
