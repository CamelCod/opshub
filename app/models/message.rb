class Message < ApplicationRecord
  belongs_to :conversation
  
  validates :direction, presence: true
  validates :direction, inclusion: { in: %w[in out] }
  validates :body, presence: true
  
  scope :incoming, -> { where(direction: 'in') }
  scope :outgoing, -> { where(direction: 'out') }
  scope :ai_generated, -> { where(ai_flag: true) }
  scope :human_generated, -> { where(ai_flag: false) }
end