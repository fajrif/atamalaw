class AddOrderToAttorneys < ActiveRecord::Migration[6.1]
  def change
		add_column :attorneys, :order_no, :integer, default: 0
  end
end
