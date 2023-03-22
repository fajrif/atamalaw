class CreateTableBanners < ActiveRecord::Migration[5.2]
  def change
    create_table :banners do |t|
      t.string   :title, null: false, default: ""
      t.string   :image, null: false, default: ""
    end
  end
end
