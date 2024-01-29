class AddPublishedDateToEvents < ActiveRecord::Migration[6.1]
  def change
		add_column :events, :published_date, :date
  end
end
