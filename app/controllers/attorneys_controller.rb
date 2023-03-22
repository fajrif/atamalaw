class AttorneysController < ApplicationController

  def index
		@meta_title = "GHP Law Firm | Team"

		@attorneys = []
		if params[:name]
			@attorneys << Attorney.where("name LIKE ?", "%#{params[:name]}%")
		else
			unless params[:industry_id] or params[:service_id] or params[:location]
				case params[:title]
				when 'counsel'
					@attorneys << Attorney.where("title LIKE ? or title LIKE ?", "%Counsel%", "%Advisor%")
				when 'associate'
					@attorneys << Attorney.where(:title => "Senior Associate")
					@attorneys << Attorney.where(:title => "Associate")
					@attorneys << Attorney.where(:title => "Trainee Associate")
				when 'support'
					@attorneys << Attorney.where(:title => "Finance Manager")
					@attorneys << Attorney.where(:title => "Finance Staff")
					@attorneys << Attorney.where(:title => "Administrative Assistance")
				else
					@attorneys << Attorney.where("title LIKE ?", "%Partner%")
				end
			end
		end

		if !params[:industry_id].try(:blank?) and !params[:service_id].try(:blank?)
			if params[:location].try(:blank?)
				@attorneys << Attorney.joins(:industries, :services).where("industries.id = ? AND services.id = ?", params[:industry_id], params[:service_id])
			else
				@attorneys << Attorney.joins(:industries, :services).where("industries.id = ? AND services.id = ? AND attorneys.location = ?", params[:industry_id], params[:service_id], params[:location])
			end
		else
			if !params[:industry_id].try(:blank?)
				if params[:location].try(:blank?)
					@attorneys << Attorney.joins(:industries).where("industries.id = ?", params[:industry_id])
				else
					@attorneys << Attorney.joins(:industries).where("industries.id = ? AND attorneys.location = ?", params[:industry_id], params[:location])
				end
			end
			if !params[:service_id].try(:blank?)
				if params[:location].try(:blank?)
					@attorneys << Attorney.joins(:services).where("services.id = ?", params[:service_id])
				else
					@attorneys << Attorney.joins(:services).where("services.id = ? AND attorneys.location = ?", params[:service_id], params[:location])
				end
			end
			if @attorneys.size <= 0 and params[:location]
				@attorneys << Attorney.where(title: ["Partner", "Of-Counsel", "Senior Advisor"], location: params[:location])
			end
		end
		@attorneys.flatten!
  end

  def show
		@attorneys = []
		@attorney = Attorney.friendly.find(params[:id])
		@meta_title = "GHP Law Firm Team | #{@attorney.try(:name)}"
  end
end
