class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  before_action :authenticate_user!
  
  def index
    render plain: "OpsHub Platform - Multi-tenant Operations Management"
  end
end