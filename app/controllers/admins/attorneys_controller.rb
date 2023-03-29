class Admins::AttorneysController < Admins::BaseController

  def index
		criteria = Attorney.where("name LIKE ?", "%#{params[:search]}%")
    @attorneys = criteria.page(params[:page]).per(10)

    respond_to do |format|
      format.html # index.html.erb
      format.xml  { render :xml => @attorneys }
      format.js
    end
  end

  def new
    @attorney = Attorney.new
  end

  def create
    @attorney = Attorney.new(params_attorney)
    if @attorney.save
      redirect_to admins_attorney_path(@attorney), :notice => "Successfully created attorney."
    else
      render :action => 'new'
    end
  end

  def show
		@attorney = Attorney.friendly.find(params[:id])
  end

  def edit
		@attorney = Attorney.friendly.find(params[:id])
  end

  def update
		@attorney = Attorney.friendly.find(params[:id])
    if @attorney.update(params_attorney)
      redirect_to admins_attorney_path(@attorney), :notice  => "Successfully updated attorney."
    else
      render :action => 'edit'
    end
  end

	def edit_photo
		@attorney = Attorney.friendly.find(params[:id])
	end

  def upload_photo
		@attorney = Attorney.friendly.find(params[:id])
    if @attorney.update(params_attorney)
			@attorney.crop_image
      redirect_to admins_attorney_path(@attorney), :notice  => "Successfully upload photo."
    else
      render :action => 'edit_photo'
    end
  end

  def destroy
		@attorney = Attorney.friendly.find(params[:id])
    @attorney.destroy
    redirect_to admins_attorneys_url, :notice => "Successfully destroyed attorney."
  end

  private

  def params_attorney
    params.require(:attorney).permit(:crop_x, :crop_y, :crop_w, :crop_h, :order_no, :name, :email, :phone, :profile, :educations, :experiences, :image, :title, :gender, :location, :linkedin, :service_ids => [], :industry_ids => [])
  end
end
