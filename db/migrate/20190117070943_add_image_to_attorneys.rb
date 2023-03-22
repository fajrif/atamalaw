class AddImageToAttorneys < ActiveRecord::Migration[5.2]
  def change
		add_column :attorneys, :image, :string
  end
end
