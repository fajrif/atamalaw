class Event < ApplicationRecord
	extend FriendlyId

  friendly_id :title, use: :slugged

	mount_uploader :image, ImageUploader

	default_scope { order(created_at: :desc) }

  # Validations
  validates_presence_of :title
  validates_presence_of :description

	def publish!(state=1)
		self.published = state
		self.save
	end

end
