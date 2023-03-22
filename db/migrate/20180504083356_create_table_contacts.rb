class CreateTableContacts < ActiveRecord::Migration[5.2]
  def change
    create_table :contacts do |t|
      t.string   :name, null: false, default: ""
      t.string   :email, null: false, default: ""
      t.string   :subject, null: false, default: ""
      t.text     :description, null: false
      t.timestamps null: false
    end

    add_index :contacts, :name
    add_index :contacts, :email
  end
end
