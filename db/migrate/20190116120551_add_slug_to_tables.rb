class AddSlugToTables < ActiveRecord::Migration[5.2]
  def change
		add_column :events, :slug, :string, unique: true
    add_index :events, :slug, unique: true
		add_column :industries, :slug, :string, unique: true
    add_index :industries, :slug, unique: true
		add_column :services, :slug, :string, unique: true
    add_index :services, :slug, unique: true
  end
end
