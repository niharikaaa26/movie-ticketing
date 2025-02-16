Rails.application.routes.draw do
  root "landing#index"

  get "signup", to: "users#new", as: "user_signup"
  post "signup", to: "users#create"

  get "login", to: "sessions#new", as: "user_login"
  post "login", to: "sessions#create"
  get "logout", to: "sessions#destroy", as: "user_logout"

  resources :users, only: [ :show, :edit, :update, :destroy ]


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
    resources :movies do
      resources :shows, only: [:index]
    end    
    resources :users do
      member do
        get :tickets
      end
    end
    resources :admins
    resources :tickets
    resources :shows do
      resources :tickets, only: [:create]
    end
  end
  resources :tickets, only: [:index, :destroy]
  resources :shows do
    resources :tickets, only: [:create]
  end
  resources :movies do
    resources :shows, only: [:index]
  end  
  resources :users do
    member do
      get :tickets
    end
  end
  resources :admins
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # get "home", to: "home#index", as: "home_index"
  # get "users/signup", to: "users#new", as: "user_signup"
  # get "login", to: "sessions#new", as: "user_login"
  # post "login", to: "sessions#create"
  # # delete 'logout', to: 'sessions#destroy'
  # get "logout", to: "sessions#destroy", as: "user_logout"


  # get "up", to: "rails/health#show", as: :rails_health_check

end
