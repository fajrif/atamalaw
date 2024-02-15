class Event < ApplicationRecord
	extend FriendlyId

  friendly_id :title, use: :slugged

	mount_uploader :image, ImageUploader
	mount_uploader :file, FileUploader

	default_scope { order(published_date: :desc) }

  # Validations
	validates_presence_of :title, :published_date
  validates_presence_of :description

	before_validation :check_published_date

	has_many :categories
	has_many :services, through: :categories

	has_many :inquiries
	has_many :attorneys, through: :inquiries

	def should_generate_new_friendly_id?
		self.title_changed?
	end

	def check_published_date
		self.published_date = Date.today if self.published_date.blank?
	end

	def publish!(state=1)
		self.published = state
		self.save
	end

end
