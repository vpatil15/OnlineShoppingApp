class RenameBookIdsToItemIdsInOrders < ActiveRecord::Migration[8.1]
  def change
    rename_column :orders, :book_ids, :item_ids
  end
end
