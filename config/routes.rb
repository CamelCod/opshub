Rails.application.routes.draw do
  devise_for :users
  root "application#index"

  require "sidekiq/web"
  mount Sidekiq::Web => "/sidekiq" if Rails.env.development?

  namespace :webhooks do
    resources :whatsapp, only: [:create]
  end
end