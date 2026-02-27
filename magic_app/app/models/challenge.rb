class Challenge < ApplicationRecord
  validates :title, presence: true
  validates :description, presence: true
  validates :strt_data, presence: true
  validates :end_date, presence: true
end
