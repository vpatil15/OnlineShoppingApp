class OrdersController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create, :index ]

  def new
    @cart_items = Item.find(session[:cart] || [])
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.item_ids = (session[:cart] || []).join(",")
    @order.user_id = current_user&.id
    if @order.save
      session[:cart] = []
      redirect_to order_path(@order), notice: "Order placed successfully!"
    else
      @cart_items = Item.find(session[:cart] || [])
      render :new
    end
  end

  def show
    @order = Order.find(params[:id])
    @items = Item.where(id: @order.item_ids.split(","))
  end

  def index
    @orders = Order.where(user_id: current_user.id)
  end

  private

  def order_params
    params.require(:order).permit(:name, :address, :email)
  end
end
