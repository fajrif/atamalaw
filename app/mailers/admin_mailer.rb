class AdminMailer < ApplicationMailer

	def contact_notification(contact_id)
		@contact = Contact.find contact_id
		mail(:to => configatron.company_info_email, :from => @contact.email, :subject => "New Message")
	end

end
