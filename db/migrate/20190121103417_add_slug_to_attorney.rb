class AddSlugToAttorney < ActiveRecord::Migration[5.2]
  def change
		add_column :attorneys, :slug, :string, unique: true
    add_index :attorneys, :slug, unique: true
  end
end
