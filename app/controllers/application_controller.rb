class ApplicationController < ActionController::Base
  # Prevent CSRF attacks by raising an exception.
  # For APIs, you may want to use :null_session instead.
  protect_from_forgery with: :exception
	layout :layout_by_resource
	before_action :set_variables

  protected

  def layout_by_resource
		if controller_path.include? "admin"
      "admin"
		elsif action_name.include? "thank_you"
      "single"
    else
      "application"
    end
  end

  def set_variables
		@industries = Industry.unscoped.alphabetically
		@services = Service.unscoped.alphabetically
		@contact = Contact.new
  end
end
