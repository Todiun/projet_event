class Attendance < ApplicationRecord
  belongs_to :user
  belongs_to :event

  after_create :new_participant_send

  def new_participant_send
    UserMailer.event_participation_email(self).deliver_now
  end
end

