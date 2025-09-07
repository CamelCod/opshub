class PriceRule < ApplicationRecord
  belongs_to :service_item
  
  validates :formula, presence: true
  validates :currency, presence: true
  
  def calculate_price(context = {})
    # Simple formula evaluation - in production, use a safe expression evaluator
    # For now, just return the base price
    service_item.base_price_cents
  end
end