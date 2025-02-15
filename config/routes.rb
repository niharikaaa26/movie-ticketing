Rails.application.routes.draw do
  root 'landing#index'

  resources :users, only: [:show, :edit, :update, :destroy, :index]

  devise_for :admins, controllers: {
    sessions: 'admin/sessions'
  }


  authenticated :admin do
    root to: "admin/dashboard#index", as: :authenticated_admin_root
  end

  devise_for :users

  resources :tickets
  resources :shows
  resources :movies
  resources :admins, only: [:index, :show, :edit, :update]

  namespace :admin do
    resources :movies
    resources :users
    resources :admins
    resources :tickets
    resources :shows

    # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
    # Can be used by load balancers and uptime monitors to verify that the app is live.

    get 'signup', to: "users#new", as: 'signup'
    get 'login', to: 'sessions#new'
    post 'login', to: 'sessions#create'
    # delete 'logout', to: 'sessions#destroy'
    get 'logout', to: "sessions#destroy", as: 'logout'


    get "up", to: "rails/health#show", as: :rails_health_check
  end
end
