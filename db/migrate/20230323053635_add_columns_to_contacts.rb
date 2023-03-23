class AddColumnsToContacts < ActiveRecord::Migration[5.2]
  def change
		add_column :contacts, :phone, :string
		add_column :contacts, :company_name, :string
		add_column :contacts, :title, :string
		add_column :industries, :caption, :string
		add_column :services, :caption, :string
  end
end
