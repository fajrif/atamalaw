class Service < ApplicationRecord
	extend FriendlyId

  friendly_id :name, use: :slugged

	mount_uploader :image, ImageUploader

	default_scope { order(order_no: :asc) }
	scope :alphabetically, -> { order(name: :asc) }

	has_many :specialities
	has_many :attorneys, through: :specialities

	has_many :categories
	has_many :events, through: :categories

  # Validations
  validates_presence_of :name
  validates_presence_of :headline
  validates_presence_of :image
  validates_presence_of :description

	def should_generate_new_friendly_id?
    name_changed?
  end
end
