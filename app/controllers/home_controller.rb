class HomeController < ApplicationController

  def index
		# get public home
		@news = Event.first(3)
  end

  def about
		# get public about
		@meta_title = "About GHP Law Firm | Precise & Personalised"
		@meta_desc = "Since the firm started in 2016, Guido Hidayanto & Partners (GHP) has been focused on building one of the only few truly full-service law firms in Indonesia."
  end

  def careers
		# get public careers
		@meta_title = "Careers at GHP Law Firm | Precise & Personalised"
  end

  def thank_you
		# get public thank_you
  end
end
