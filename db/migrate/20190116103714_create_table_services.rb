class CreateTableServices < ActiveRecord::Migration[5.2]
  def change
    create_table :services do |t|
      t.string   :name, null: false, default: ""
      t.string   :headline, null: false, default: ""
      t.string   :description, null: false, default: ""
      t.string   :image, null: false, default: ""
      t.timestamps null: false
    end

    add_index :services, :name, unique: true
  end
end
