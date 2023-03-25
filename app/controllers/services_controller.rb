class ServicesController < ApplicationController

  def index
		@inner_banner = true
		@services = Service.all
  end

  def show
		@service = Service.where(:slug => params[:id]).try(:first)
  end
end
