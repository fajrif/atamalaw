class AddTitleToAttorney < ActiveRecord::Migration[5.2]
  def change
		add_column :attorneys, :title, :string
  end
end
