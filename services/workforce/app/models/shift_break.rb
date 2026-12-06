class ShiftBreak < ApplicationRecord
  enum kind: %i[lunch rest custom]
  validates :starts_at, :ends_at, presence: true
  belongs_to :shift, foreign_key: :shift_id
end
