class Contact < ApplicationRecord

  # Validations
  validates_presence_of :name, :company_name, :email, :phone, :title, :description

	validates_format_of :email, :with => /\A([^@\s]+)@((?:[-a-z0-9]+\.)+[a-z]{2,})\Z/i

end
