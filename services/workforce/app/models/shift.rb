class Shift < ApplicationRecord
  validates :member_id, :starts_on, :starts_at,:ends_on, presence: true
  enum staus: %i[ scheduled completed cancelled ]
  has_many :shift_breaks, dependent: :destroy, foreign_key: :shift_id
  validate do
    errors.add(:ends_at, "must follow start on the same UTC date") if starts_at && ends_at && !(ends_at > starts_at && ends_at.utc.to_date == starts_at.utc.to_date)
  end
end
