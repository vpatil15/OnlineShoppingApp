Rails.application.routes.draw do
  get "items/index"
  get "items/show"
  get "items/new"
  get "items/create"
  get "items/edit"
  get "items/update"
  get "items/destroy"
  root "items#index"
  resources :items
  resources :books
  devise_for :users
  devise_for :admins
  devise_scope :user do
    get "users/sign_out", to: "devise/sessions#destroy"
  end
  post "add_to_cart/:id", to: "carts#add", as: "add_to_cart"
  delete "remove_from_cart/:id", to: "carts#remove", as: "remove_from_cart"
  get "cart", to: "carts#show", as: "cart"
  resources :orders, only: [ :new, :create, :show, :index ]
  get "my_orders", to: "orders#index", as: "my_orders"
  get "admin", to: "admin#index", as: "admin"
  get "admin/login", to: "admin_sessions#new", as: "admin_login"
  post "admin/login", to: "admin_sessions#create"
  delete "admin/logout", to: "admin_sessions#destroy", as: "admin_logout"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
