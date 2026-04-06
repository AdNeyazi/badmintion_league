Rails.application.routes.draw do
  devise_for :users

  resources :players, only: [:index, :new, :create, :destroy]
  resources :matches, only: [:index, :new, :create]

  get  'leaderboard', to: 'leaderboard#index', as: :leaderboard

  root 'leaderboard#index'   # "/" loads the leaderboard

  get "up" => "rails/health#show", as: :rails_health_check
end