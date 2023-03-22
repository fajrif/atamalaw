class ContactsController < ApplicationController

  def create
    @contact = Contact.new(params_contact)
    if @contact.save
			AdminMailer.contact_notification(@contact.id)
      redirect_to thank_you_path(:success => "1")
    else
			redirect_to thank_you_path
    end
  end

  def direct
		AdminMailer.contact_attorney(params[:attorney_email], params[:name], params[:email], params[:phone], params[:message])
		redirect_to thank_you_path(:success => "1")
  end

  private

  def params_contact
    params.require(:contact).permit(:name, :email, :subject, :description)
  end
end
