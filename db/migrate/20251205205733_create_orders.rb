class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :name
      t.string :address
      t.string :email
      t.text :book_ids

      t.timestamps
    end
  end
end
