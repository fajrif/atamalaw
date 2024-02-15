class Admins::EventsController < Admins::BaseController

  def index
		criteria = Event.where("title LIKE ?", "%#{params[:search]}%")
    @events = criteria.page(params[:page]).per(10)

    respond_to do |format|
      format.html # index.html.erb
      format.xml  { render :xml => @events }
      format.js
    end
  end

  def new
    @event = Event.new
  end

  def create
    @event = Event.new(params_event)
    if @event.save
      redirect_to admins_event_path(@event), :notice => "Successfully created event."
    else
      render :action => 'new'
    end
  end

  def show
		@event = Event.friendly.find(params[:id])
  end

  def edit
		@event = Event.friendly.find(params[:id])
  end

  def update
		@event = Event.friendly.find(params[:id])
    if @event.update(params_event)
      redirect_to admins_event_path(@event), :notice  => "Successfully updated event."
    else
      render :action => 'edit'
    end
  end

  def destroy
		@event = Event.friendly.find(params[:id])
    @event.destroy
    redirect_to admins_events_url, :notice => "Successfully destroyed event."
  end

  private

  def params_event
    params.require(:event).permit(:image, :file, :title, :headline, :description, :published, :published_date, :attorney_ids => [])
  end
end
