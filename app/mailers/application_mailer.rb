class ApplicationMailer < ActionMailer::Base
  default from: configatron.company_info_email
  layout 'mailer'
end
