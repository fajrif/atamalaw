class Admins::IndustriesController < Admins::BaseController

  def index
		criteria = Industry.where("name LIKE ?", "%#{params[:search]}%")
    @industries = criteria.page(params[:page]).per(10)

    respond_to do |format|
      format.html # index.html.erb
      format.xml  { render :xml => @industries }
      format.js
    end
  end

  def new
    @industry = Industry.new
  end

  def create
    @industry = Industry.new(params_industry)
    if @industry.save
      redirect_to admins_industry_path(@industry), :notice => "Successfully created industry."
    else
      render :action => 'new'
    end
  end

  def show
		@industry = Industry.friendly.find(params[:id])
  end

  def edit
		@industry = Industry.friendly.find(params[:id])
  end

  def update
		@industry = Industry.friendly.find(params[:id])
    if @industry.update(params_industry)
      redirect_to admins_industry_path(@industry), :notice  => "Successfully updated industry."
    else
      render :action => 'edit'
    end
  end

  def destroy
		@industry = Industry.friendly.find(params[:id])
    @industry.destroy
    redirect_to admins_industries_url, :notice => "Successfully destroyed industry."
  end

  private

  def params_industry
    params.require(:industry).permit(:image, :name, :headline, :description, :order_no, :caption)
  end
end
