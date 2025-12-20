class ItemsController < ApplicationController
  before_action :authenticate_admin!, only: [ :new, :create, :edit, :update, :destroy ]
  before_action :find_item, only: [ :show, :edit, :update, :destroy ]

  def index
    if params[:search].present?
      query = "%#{params[:search]}%"
      @items = Item.where("name LIKE ? OR description LIKE ?", query, query)
    else
      @items = Item.all.order(created_at: :desc)
    end
  end

  def show
    # @item is set by before_action
  end

  def new
    @item = Item.new
  end

  def create
    @item = Item.new(item_params)
    if @item.save
      redirect_to items_path, notice: "Item created successfully."
    else
      flash.now[:alert] = @item.errors.full_messages.join(", ")
      render :new
    end
  end

  def edit
    # @item is set by before_action
  end

  def update
    if @item.update(item_params)
      redirect_to items_path, notice: "Item updated successfully."
    else
      flash.now[:alert] = @item.errors.full_messages.join(", ")
      render :edit
    end
  end

  def destroy
    @item.destroy
    redirect_to items_path, notice: "Item deleted."
  end

  private
  def find_item
    @item = Item.find(params[:id])
  end

  def item_params
    params.require(:item).permit(:name, :description, :price, :image_url)
  end
end
