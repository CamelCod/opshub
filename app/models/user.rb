class User < ApplicationRecord
  devise :database_authenticatable, :recoverable, :rememberable, :validatable
  
  belongs_to :account, optional: true
  
  validates :email, presence: true, uniqueness: true
end