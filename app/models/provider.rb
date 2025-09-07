class Provider < ApplicationRecord
  belongs_to :account
  
  validates :provider_type, presence: true
  validates :provider_type, inclusion: { in: %w[whatsapp telegram email sms] }
end