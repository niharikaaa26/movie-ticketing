# Rails.application.routes.draw do
#   namespace :admin do
#     get "dashboard/index"
#   end
#   root "landing#index"
#
#   # User signup and login
#   get "signup", to: "users#new", as: "user_signup"
#   devise_for :users, controllers: { sessions: 'sessions' }
#   resources :users, only: [:show, :create, :edit, :update, :destroy, :index]
#
#   # Admin login and routes
#   devise_for :admins, controllers: {
#     sessions: "admin/sessions"
#   }
#
#   authenticated :admin do
#     root to: "admin/dashboard#index", as: :authenticated_admin_root
#   end
#
#   # User routes
#   resources :tickets
#   resources :shows
#   resources :movies
#   resources :home, only: [:index]
#
#   # Admin routes
#   namespace :admin do
#     # Dashboard
#     root "dashboard#index", as: "dashboard"
#
#     # Movie management
#     resources :movies do
#       resources :shows, only: [:create, :edit, :update, :destroy]
#     end
#
#     # User management (Admin can create, view, update, delete users)
#     resources :users do
#       member do
#         get :tickets # View tickets for a specific user
#       end
#     end
#
#     # Show management (Admin can create, view, update, delete shows)
#     resources :shows do
#       resources :tickets, only: [:create] # Admin creates tickets for a show
#     end
#
#     # Ticket management (Admin can view, delete tickets)
#     resources :tickets, only: [:index, :destroy]
#
#     # Admin management (Admin can view their own profile, update)
#     resources :admins, only: [:index, :show, :edit, :update]
#   end
#
#   # User routes for tickets and profile (non-admin users)
#   resources :tickets, only: [:index, :create, :show, :destroy]
#   resources :shows, only: [:index, :show] do
#     resources :tickets, only: [:create] # User can book tickets for a show
#   end
#   resources :movies, only: [:index, :show] do
#     resources :shows, only: [:index] # User can view shows for a specific movie
#   end
#
#   # Define user profile routes
#   resources :users, only: [:show, :edit, :update] do
#     member do
#       get :tickets # User can view their tickets
#     end
#   end
#
#   # Routes for login and logout (using sessions)
#   get "login", to: "sessions#new", as: "user_login"
#   post "login", to: "sessions#create"
#   get "logout", to: "sessions#destroy", as: "user_logout"
#
#   # Health check route (if needed)
#   # get "up", to: "rails/health#show", as: :rails_health_check
# end

# Rails.application.routes.draw do
#   namespace :admin do
#     get "dashboard/index"
#   end
#   root "landing#index"
#
#   # Admin namespace routes
#   namespace :admin do
#     get 'dashboard', to: 'dashboard#index'
#     resources :movies do
#       resources :shows, only: [:index, :new, :create, :edit, :update, :destroy]
#     end
#     resources :users
#     resources :tickets
#   end
#
#   # Public-facing routes
#   resources :movies, only: [:index, :show] do
#     resources :shows, only: [:index]
#   end
#   resources :shows, only: [:show] do
#     resources :tickets, only: [:create]
#   end
#   resources :tickets, only: [:show]
# end
Rails.application.routes.draw do
  root "landing#index"

  # User Authentication (Signup, Login, Logout)
  get "signup", to: "users#new", as: "user_signup"
  devise_for :users, controllers: { sessions: "sessions" }
  devise_for :admins, controllers: { sessions: "admin/sessions" }, skip: [:registrations]


  # Admin Authentication (Only login/logout, no signup)
  #devise_for :admins, skip: [:registrations]
  #, controllers: {
  #sessions: "admin/sessions"
  #}

  # Admin Dashboard & Management
  namespace :admin do
    get 'dashboard', to: 'dashboard#index', as: :dashboard
    resources :sessions, only: [:new, :create, :destroy]

    # Admin can manage movies & their shows
    resources :movies do
      resources :shows, only: [:index, :new, :create, :edit, :update, :destroy]
    end

    # Admin can manage users and view their tickets
    resources :users do
      member do
        get :tickets
      end
    end

    # Admin can manage shows and tickets for shows
    resources :shows do
      resources :tickets, only: [:create]
    end

    # Admin can manage tickets
    resources :tickets, only: [:index, :destroy]

    # Admin profile management (Admin can update their info)
    resources :admins, only: [:index, :show, :edit, :update]
  end

  # User Routes (Users can only view & book tickets)
  resources :users, only: [:show, :edit, :update] do
    member do
      get :tickets  # View user's booked tickets
    end
  end

  # Movies & Shows (Public users can view)
  resources :movies, only: [:index, :show] do
    resources :shows, only: [:index]
  end

  # Shows & Ticket Booking (Users can book tickets)
  resources :shows, only: [:index, :show] do
    resources :tickets, only: [:create]
  end

  # Tickets (User can view their tickets)
  resources :tickets, only: [:index, :show]

  # User Authentication Routes
  get "login", to: "sessions#new", as: "user_login"
  post "login", to: "sessions#create"
  get "logout", to: "sessions#destroy", as: "user_logout"

  # Home Page Route
  get "home", to: "home#index", as: "home"
end
