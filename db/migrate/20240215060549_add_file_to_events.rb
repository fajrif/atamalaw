class AddFileToEvents < ActiveRecord::Migration[6.1]
  def change
    add_column :events, :file, :string
  end
end
