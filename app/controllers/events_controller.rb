class EventsController < ApplicationController
	before_action :set_inner_banner

  def index
    @events = Event.all.page(params[:page]).per(6)

    respond_to do |format|
      format.html # index.html.erb
      format.js
    end
  end

  def show
		@event = Event.where(:slug => params[:id]).try(:first)
		@news = Event.where.not(id: @event.id).limit(3)
		@attorneys = @event.attorneys
		@services = Service.all
  end

	protected

	def set_inner_banner
		@inner_banner = true
	end

end
