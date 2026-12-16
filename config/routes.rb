Rails.application.routes.draw do
  resources :hotels, only: [:index, :show]
  resources :rooms, only: [:index, :show] do
    resources :bookings, only: [:create]
  end

  devise_for :users
  root to: "hotels#index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
end
