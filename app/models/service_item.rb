class ServiceItem < ApplicationRecord
  belongs_to :account
  has_many :price_rules, dependent: :destroy
  
  validates :kind, presence: true
  validates :name, presence: true
  validates :base_price_cents, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  def base_price
    Money.new(base_price_cents, 'USD')
  end
  
  def base_price=(amount)
    self.base_price_cents = amount.to_f * 100
  end
end