class CreateSpecialities < ActiveRecord::Migration[5.2]
  def change
    create_table :specialities do |t|
      t.references   :attorney
      t.references   :service
    end
  end
end
