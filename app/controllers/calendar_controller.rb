class CalendarController < ApplicationController
  def index
    @current_date = Date.current
    @week_start = @current_date.beginning_of_week(:sunday)
    @days = (0..6).map { |i| @week_start + i.days }
    @events = Event.for_week(@current_date).group_by { |e| e.starts_at.to_date }
  end
end
