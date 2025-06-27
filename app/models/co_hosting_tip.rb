class CoHostingTip < ApplicationRecord
  has_many :videos, dependent: :destroy

  validates :topic, presence: true, uniqueness: true
  validates :neighborhood, presence: true
  validates :source_url, presence: true

  scope :by_neighborhood, ->(neighborhood) { where(neighborhood: neighborhood) }
  scope :positive_sentiment, -> { where(sentiment: 'positive') }
end
