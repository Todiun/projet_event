class Event < ApplicationRecord

  #validations ------------------------
validates :start_date, presence: true
validate :start_date_cannot_be_in_the_past
validates :title, presence: true,
                  length: { in: 5..140 }
validates :duration, presence: true,
                     numericality: { greater_than: 0 }
validate :duration_multiple_of_five
validates :description, presence: true,
                        length: { in: 20..1000 }
validates :price, presence: true,
                  numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 1000 }
validates :location, presence: true

private
#methods ----------------------------------
  def duration_multiple_of_five
    if duration.present? && duration % 5 != 0
      errors.add(:duration, "doit être un multiple de 5")
    end
  end

  def start_date_cannot_be_in_the_past
    if start_date.present? && start_date < Time.current
      errors.add(:start_date, "ne peut pas être dans le passé")
    end
  end





end