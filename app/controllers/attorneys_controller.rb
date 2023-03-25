class AttorneysController < ApplicationController

  def index
		@attorneys = Attorney.all
  end

  def show
		@attorney = Attorney.friendly.find(params[:id])
  end
end
