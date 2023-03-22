class AddOrderToServices < ActiveRecord::Migration[5.2]
  def change
		add_column :services, :order_no, :integer
		add_column :industries, :order_no, :integer
  end
end
