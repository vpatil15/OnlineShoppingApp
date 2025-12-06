class CartsController < ApplicationController
  def add
    item = Item.find(params[:id])
    session[:cart] ||= []
    session[:cart] << item.id
    redirect_to items_path, notice: "Added '#{item.name}' to cart."
  end

  def remove
    session[:cart] ||= []
    session[:cart].delete(params[:id].to_i)
    redirect_to cart_path, notice: 'Item removed from cart.'
  end

  def show
    @cart_items = Item.where(id: session[:cart] || [])
  end
end
