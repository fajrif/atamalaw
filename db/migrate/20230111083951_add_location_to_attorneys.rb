class AddLocationToAttorneys < ActiveRecord::Migration[5.2]
  def change
		add_column :attorneys, :location, :string, default: "Jakarta"
  end
end
