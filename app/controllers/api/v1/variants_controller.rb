class Api::V1::VariantsController < ApplicationController
  def index
    @variants = Variant.where(product_id: params[:product_id])
    render json: @variants
  end

  def create
    @variant = Variant.new(params.require(:variant).permit(:product_id, :sku, :color, :size, :price_modifier))
    if @variant.save
      render json: @variant, status: :created
    else
      render json: { errors: @variant.errors }, status: :unprocessable_entity
    end
  end
end
