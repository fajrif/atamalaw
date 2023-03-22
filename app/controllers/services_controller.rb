class ServicesController < ApplicationController

  def index
		@meta_title = "GHP Law Firm | Practice Areas"
		@meta_desc = "Learn more about our practice areas. Full service means full service. Our team has the local know-how and expertise to service our clients."
  end

  def show
		@service = Service.where(:slug => params[:id]).try(:first)
		@attorneys = @service.attorneys.where("title LIKE ?", "%Partner%")
		@meta_title = "GHP Law Firm Practice Area | #{@service.try(:name)}"
		@meta_desc = @service.try(:headline)
  end
end
