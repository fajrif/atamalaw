class CreateTableEvents < ActiveRecord::Migration[5.2]
  def change
    create_table :events do |t|
      t.string   :title, null: false, default: ""
      t.string   :description, null: false, default: ""
      t.string   :image, null: false, default: ""
      t.integer  :published, null: false, default: 0
      t.timestamps null: false
    end

    add_index :events, :title, unique: true
    add_index :events, :published
  end
end
