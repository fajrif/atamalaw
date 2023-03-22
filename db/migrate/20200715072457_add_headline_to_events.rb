class AddHeadlineToEvents < ActiveRecord::Migration[5.2]
  def change
		add_column :events, :headline, :string
  end
end
