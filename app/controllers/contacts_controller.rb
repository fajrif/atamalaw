class ContactsController < ApplicationController
	before_action :set_inner_banner

	def show
		@contact = Contact.new
	end

  def create
    @contact = Contact.new(params_contact)
		if verify_recaptcha(model: @contact) && @contact.save
			# AdminMailer.contact_notification(@contact.id)
			flash[:notice] = "Thank you for contacting us, we will assist your inquiry soon!"
      redirect_to contact_path
    else
			flash[:alert] = "Sorry some error occur!"
			render :show
    end
  end

  private

  def params_contact
    params.require(:contact).permit(:name, :email, :phone, :company_name, :title, :description)
  end

	def set_inner_banner
		@inner_banner = true
	end
end
