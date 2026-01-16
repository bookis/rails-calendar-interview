class Event < ApplicationRecord
  validates :title, presence: true
  validates :starts_at, presence: true
  validates :ends_at, presence: true

  scope :for_date, ->(date) { where(starts_at: date.all_day) }
  scope :for_week, ->(date) {
    beginning = date.beginning_of_week(:sunday)
    ending = date.end_of_week(:sunday)
    where(starts_at: beginning..ending).order(:starts_at)
  }
end
