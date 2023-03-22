class CreateCoverages < ActiveRecord::Migration[5.2]
  def change
    create_table :coverages do |t|
      t.references   :attorney
      t.references   :industry
    end
  end
end
