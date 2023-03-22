class CreateTableAttorneys < ActiveRecord::Migration[5.2]
  def change
    create_table :attorneys do |t|
      t.string   :name, null: false, default: ""
      t.string   :email, null: false, default: ""
      t.string   :phone
      t.string   :profile
      t.string   :experiences
      t.string   :activities
      t.integer  :consulting, null: false, default: 0
      t.integer  :practice, null: false, default: 0
      t.integer  :business_law, null: false, default: 0
      t.string   :educations
      t.string   :languages
      t.timestamps null: false
    end

    add_index :attorneys, :email, unique: true
    add_index :attorneys, :name
  end
end
