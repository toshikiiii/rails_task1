class EventsController < ApplicationController
def index
  @events = Event.all
  @events_count = @events.count
  @today = Date.current 
end

  def show
    @event = Event.find(params[:id])
  end

  def new
    @event = Event.new
  end

  def create
    @event = Event.new(event_params)
    if @event.save
      redirect_to @event, notice: '予定を作成しました。'
    else
      @event.start_time = Time.zone.parse(@event.start_time) if @event.start_time.is_a?(String)
@event.end_time = Time.zone.parse(@event.end_time) if @event.end_time.is_a?(String)
      render :new
    end
  end

  def edit
    @event = Event.find(params[:id])
  end

  def update
    @event = Event.find(params[:id])
    if @event.update(event_params)
      redirect_to @event, notice: '予定を更新しました。'
    else
      render :edit
    end
  end

  def destroy
    @event = Event.find(params[:id])
    @event.destroy
    redirect_to events_path, notice: '予定を削除しました。'
  end

  private

def event_params
  params.require(:event).permit(:title, :memo, :start_time, :end_time, :all_day)
end
end