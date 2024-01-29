class CreateCategories < ActiveRecord::Migration[6.1]
  def change
    create_table :categories do |t|
			t.belongs_to :event
			t.belongs_to :service
    end
  end
end
