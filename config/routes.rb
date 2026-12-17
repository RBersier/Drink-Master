Rails.application.routes.draw do
  resources :favorites, only: :index
  resource :cart, only: [:show, :destroy]
  resources :users, only: [:new, :create]
  resource :session
  resources :passwords, param: :token
  resources :drinks do
    resource :favorite, only: %i[create destroy]
    post :add_to_cart, on: :member
    resources :reviews, except: :index
  end
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  root "drinks#index"
end
