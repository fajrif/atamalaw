class HomeController < ApplicationController
	before_action :set_inner_banner, only: [:about, :terms, :privacy, :partners]

  def index
		# get public home
		@news = Event.first(3)
  end

  def about
		# get public about
  end

  def terms
		# get public careers
  end

  def privacy
		# get public careers
  end

  def partners
		# get public careers
  end

	protected

	def set_inner_banner
		@inner_banner = true
	end
end
