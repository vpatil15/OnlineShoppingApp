class AddUserIdToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :user_id, :integer
    add_index :orders, :user_id
  end
end
