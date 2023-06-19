class Admins::AdminsController < Admins::BaseController

  def index
    @admins = Admin.all.page(params[:page]).per(10)

    respond_to do |format|
      format.html # index.html.erb
      format.xml  { render :xml => @admins }
      format.js
    end
  end

  def show
		@admin = Admin.find(params[:id])
  end

  def new
    @admin = Admin.new
  end

  def create
    @admin = Admin.new(params_admin)
    if @admin.save
      redirect_to admins_admin_path(@admin), :notice => "Successfully created admin."
    else
      render :action => 'new'
    end
  end

  def edit
		@admin = Admin.find(params[:id])
  end

  def change_password
  end

	def update_password
		if current_admin.update(email: params_admin[:email], password: params_admin[:password], password_confirmation: params_admin[:password_confirmation])
			redirect_to change_password_admins_admins_path, :notice  => "Successfully updated your password."
		else
			render :action => 'change_password'
		end
	end

	def update
		@admin = Admin.find(params[:id])
		if @admin.update_attributes(params_admin.reject{|_, v| v.blank?})
			redirect_to admins_admin_path(@admin), :notice  => "Successfully updated admin."
		else
			render :action => 'edit'
		end
	end

  def destroy
		@admin = Admin.find(params[:id])
    @admin.destroy
    redirect_to admins_admins_url, :notice => "Successfully destroyed admin."
  end

  private

  def params_admin
    params.require(:admin).permit(:email, :password, :password_confirmation, :role, court_ids: [])
  end

end
