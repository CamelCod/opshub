class Conversation < ApplicationRecord
  include AASM
  
  belongs_to :account
  has_many :messages, dependent: :destroy
  
  validates :channel, presence: true
  validates :status, presence: true
  
  aasm column: :status do
    state :open, initial: true
    state :closed
    state :archived
    
    event :close do
      transitions from: :open, to: :closed
    end
    
    event :archive do
      transitions from: [:open, :closed], to: :archived
    end
    
    event :reopen do
      transitions from: [:closed, :archived], to: :open
    end
  end
end