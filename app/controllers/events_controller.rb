class EventsController < ApplicationController
  rescue_from ActiveRecord::RecordInvalid do |exception|
    redirect_to root_path, alert: exception.record.errors.full_messages.to_sentence
  end

  def create
    @event = Event.new(event_params)
    @event.save!

    redirect_to root_path, notice: "Event created successfully."
  end

  private

  def event_params
    params.require(:event).permit(:title, :starts_at, :ends_at)
  end
end
