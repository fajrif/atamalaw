module ApplicationHelper
	def title(page_title, small_title = nil)
    content_for(:title) { h(page_title.to_s) }
    content_for(:page_title) do
			content_tag(:h2, :class => "section-title") do
				title = page_title.to_s + " "
				title += content_tag(:small) do
					small_title.to_s
				end if small_title
				title.html_safe
			end
		end
  end

	def flash_messages_contact
    messages = ""
    flash.each do |name, msg|
			if msg == "Thank you for contact us" || msg == "Some error occur"
				messages += content_tag :div, :id => "#{name.to_sym == :notice ? "Success" : "Error"}Message" do
					content_tag :div, :class => "alert alert-#{name.to_sym == :notice ? "success" : "danger"}" do
						content_tag(:strong, name.to_sym == :notice ? "Success!" : "Error!") + " " + msg
					end
				end unless msg == true
			end
    end
    messages.html_safe
  end

	def flash_messages_appointment
    messages = ""
    flash.each do |name, msg|
			if msg == "Thank you for schedulling with us" || msg == "There are some error occur"
				messages += content_tag :div, :id => "#{name.to_sym == :notice ? "Success" : "Error"}Message" do
					content_tag :div, :class => "alert alert-#{name.to_sym == :notice ? "success" : "danger"}" do
						content_tag(:strong, name.to_sym == :notice ? "Success!" : "Error!") + " " + msg
					end
				end unless msg == true
			end
    end
    messages.html_safe
  end

	def flash_message
    messages = ""
    flash.each do |name, msg|
			messages += content_tag :div, :id => "#{name.to_sym == :notice ? "Success" : "Error"}Message" do
				content_tag :div, :class => "alert alert-#{name.to_sym == :notice ? "success" : "danger"}" do
					content_tag(:strong, name.to_sym == :notice ? "Success!" : "Error!") + " " + msg
				end
			end unless msg == true
    end
    messages.html_safe
  end

	def current_path?(*path)
		re = Regexp.union(path)
		return 'current' if request.path.match(re)
		''
  end

	def truncate_paragraph(desc, length=0)
		unless desc.blank?
			if length > 0
				truncate(Nokogiri::HTML.parse(desc).css('p')[0].text, length: length, omission: "...")
			else
				Nokogiri::HTML.parse(desc).css('p')[0].text
			end
		end
  end

	def truncate_string(content, max)
    if content.length > max
        truncated = ""
        collector = ""
        content = content.split(" ")
        content.each do |word|
            word = word + " "
            collector << word
            truncated << word if collector.length < max
        end
        truncated = truncated.strip.chomp(",").concat("...")
    else
        truncated = content
    end
    return truncated
	end

  def is_manage_data_page?
		controller.controller_name == "attorneys" ||
		controller.controller_name == "industries" ||
		controller.controller_name == "services" ||
		controller.controller_name == "contacts" ||
		controller.controller_name == "events"
  end

  def is_service_page?
		controller.controller_name == "services" && controller.action_name == "show" ||
		controller.controller_name == "industries" && controller.action_name == "show"
  end

  def is_home_page?
		controller.controller_name == "home" && controller.action_name == "index"
  end
end
