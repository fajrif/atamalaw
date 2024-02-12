class CreateInquiries < ActiveRecord::Migration[6.1]
  def change
    create_table :inquiries do |t|
			t.belongs_to :event
			t.belongs_to :attorney
    end
  end
end
