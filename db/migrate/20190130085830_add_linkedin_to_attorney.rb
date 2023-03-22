class AddLinkedinToAttorney < ActiveRecord::Migration[5.2]
  def change
		add_column :attorneys, :linkedin, :string
  end
end
