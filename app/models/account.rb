class Account < ApplicationRecord
  has_many :users, dependent: :destroy
  has_many :conversations, dependent: :destroy
  has_many :providers, dependent: :destroy
  has_many :service_items, dependent: :destroy
  has_many :embeddings, dependent: :destroy
  
  validates :name, presence: true
  validates :subdomain, presence: true, uniqueness: true
end