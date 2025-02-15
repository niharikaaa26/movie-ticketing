Rails.application.routes.draw do
  root "landing#index"

  get "signup", to: "users#new", as: "user_signup"
  devise_for :users, controllers: { sessions: 'sessions' }
  resources :users, only: [ :show, :create, :edit, :update, :destroy, :index ]

  devise_for :admins, controllers: {
    sessions: "admin/sessions"
  }


  authenticated :admin do
    root to: "admin/dashboard#index", as: :authenticated_admin_root
  end



  resources :tickets
  resources :shows
  resources :movies
  resources :admins, only: [:index, :show, :edit, :update]
  resources :home, only: [:index]

  namespace :admin do
    resources :movies
    resources :users
    resources :admins
    resources :tickets
    resources :shows

    # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
    # Can be used by load balancers and uptime monitors to verify that the app is live.

    get "login", to: "sessions#new"
    post "login", to: "sessions#create"
    # delete 'logout', to: 'sessions#destroy'
    get "logout", to: "sessions#destroy", as: "logout"

    get "up", to: "rails/health#show", as: :rails_health_check
  end

  # get "home", to: "home#index", as: "home_index"
  # get "users/signup", to: "users#new", as: "user_signup"
  get "login", to: "sessions#new", as: "user_login"
  post "login", to: "sessions#create"
  # delete 'logout', to: 'sessions#destroy'
  get "logout", to: "sessions#destroy", as: "user_logout"


  # get "up", to: "rails/health#show", as: :rails_health_check

end
