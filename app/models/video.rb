class Video < ApplicationRecord
  belongs_to :co_hosting_tip

  validates :script, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending approved produced uploaded failed] }
  validates :youtube_id, uniqueness: true, allow_nil: true

  scope :pending, -> { where(status: 'pending') }
  scope :approved, -> { where(status: 'approved') }
  scope :produced, -> { where(status: 'produced') }
  scope :uploaded, -> { where(status: 'uploaded') }
  scope :failed, -> { where(status: 'failed') }
end
