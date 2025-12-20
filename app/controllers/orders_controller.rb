class OrdersController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create, :index ]

  def new
    @cart_items = Item.find(session[:cart] || [])
    @order = Order.new
  end

  def create
    @order = Order.new(order_params)
    @order.user = current_user
    @order.item_ids = (session[:cart] || []).join(",")
    if @order.save
      session[:cart] = []
      redirect_to my_orders_path, notice: "Order placed successfully."
    else
      @cart_items = Item.find(session[:cart] || [])
      render :new
    end
  end

  def index
    @orders = current_user.orders
  end

  def show
    @order = Order.find(params[:id])
    @items = Item.where(id: @order.item_ids.to_s.split(","))
  end

  private
  def order_params
    params.require(:order).permit(:name, :email, :address)
  end
end
