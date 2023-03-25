class IndustriesController < ApplicationController

  def index
		@inner_banner = true
		@industries = Industry.all
  end

  def show
		@industry = Industry.where(:slug => params[:id]).try(:first)
  end
end
