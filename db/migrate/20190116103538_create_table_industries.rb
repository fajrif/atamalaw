class CreateTableIndustries < ActiveRecord::Migration[5.2]
  def change
    create_table :industries do |t|
      t.string   :name, null: false, default: ""
      t.string   :headline, null: false, default: ""
      t.string   :description, null: false, default: ""
      t.string   :image, null: false, default: ""
      t.timestamps null: false
    end

    add_index :industries, :name, unique: true
  end
end
