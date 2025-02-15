Rails.application.routes.draw do
  devise_for :admin, controllers: { sessions: 'admin/sessions' }
  authenticated :admin do
    root to: "admin/dashboard#index", as: :authenticated_admin_root
  end

  devise_for :users

  resources :tickets
  resources :shows
  resources :movies
  resources :users
  resources :admins, only: [:index, :show, :edit, :update]

  namespace :admin do
    root "dashboard#index"
    resources :movies
    resources :shows
    resources :users
    resources :tickets
  end
  Rails.application.routes.draw do
    resources :tickets do
      member do
        patch :cancel
      end
    end
  end



  get "up", to: "rails/health#show", as: :rails_health_check
end
