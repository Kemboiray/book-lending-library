Rails.application.routes.draw do
  resources(:borrowings, only: [ :index ]) do
    member do
      put "clear"
    end
  end
  resources :books do
    member do
      post "borrow"
    end
  end
  resources :users, only: [ :new, :create ]
  get "users/:user_id/borrowings", to: "users#borrowings", as: "user_borrowings"
  get "borrowings/search", to: "borrowings#search"
  resource :session
  resources :passwords, param: :token

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "home#root"
end
