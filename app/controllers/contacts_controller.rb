class ContactsController < ApplicationController

	def show
	end

  def create
    @contact = Contact.new(params_contact)
    if @contact.save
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
end
