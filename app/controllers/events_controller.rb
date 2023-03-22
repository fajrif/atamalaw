class EventsController < ApplicationController

  def index
		criteria = Event.all
    @events = criteria.page(params[:page]).per(12)
		@meta_title = "GHP Law Firm | News & Publications"

    respond_to do |format|
      format.html # index.html.erb
      format.js
    end
  end

  def show
		@event = Event.where(:slug => params[:id]).try(:first)
		doc = Nokogiri::HTML(@event.description)
		@link = doc.css("a").first[:href]
		@meta_title = "GHP Law Firm News & Publications | #{@event.try(:title)}"
  end

end
