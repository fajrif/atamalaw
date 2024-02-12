class Attorney < ApplicationRecord
	extend FriendlyId

  friendly_id :name, use: :slugged

	mount_uploader :image, PhotoUploader

	default_scope { order(order_no: :asc) }

	has_many :specialities
	has_many :services, through: :specialities

	has_many :coverages
	has_many :industries, through: :coverages

	has_many :inquiries
	has_many :events, through: :inquiries

  # Validations
  validates_presence_of :name
  validates_presence_of :email

  attr_accessor :crop_x, :crop_y, :crop_w, :crop_h

  def crop_image
    image.recreate_versions! if crop_x.present?
  end

  def gender_label
    self.gender == 0 ? "Female" : "Male"
  end

  def should_generate_new_friendly_id?
    name_changed?
  end
end
