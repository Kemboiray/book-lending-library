class AddInventoryCountToBooks < ActiveRecord::Migration[8.0]
  def change
    add_column :books, :inventory_count, :integer, default: 0, null: false
    add_check_constraint :books, 'inventory_count >= 0', name: 'check_books_inventory_count_non_negative'
  end
end
