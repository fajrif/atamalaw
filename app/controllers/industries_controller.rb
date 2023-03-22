class IndustriesController < ApplicationController

  def index
		@meta_title = "GHP Law Firm | Industry Focus"
		@meta_desc = "Our cross-practice team is well equipped to be your partner and advise across sectors and industries in Indonesia - combining our in-depth local knowledge with an international outlook."
  end

  def show
		@industry = Industry.where(:slug => params[:id]).try(:first)
		@attorneys = @industry.attorneys.where("title LIKE ?", "%Partner%")
		@meta_title = "GHP Law Firm Industry Focus | #{@industry.try(:name)}"
		@meta_desc = @industry.try(:headline)
  end
end
