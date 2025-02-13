Rails.application.routes.draw do
  devise_for :admin
  authenticated :admin do
    root to: "admin/dashboard#index", as: :authenticated_admin_root
  end

  devise_for :users

  resources :tickets
  resources :shows
  resources :movies
  resources :users
  resources :admins

  namespace :admin do
    root "dashboard#index"
    resources :movies
    resources :shows
    resources :users, except: [:destroy]
    resources :tickets
  end

  get "up", to: "rails/health#show", as: :rails_health_check
end
