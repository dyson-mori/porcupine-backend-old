Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/create',
  }, defaults: { format: :json }

  devise_scope :user do
    get '/validate_token', to: 'users#validate_token'
    get '/me', to: 'users#me'
    post '/signup', to: 'users/create#create'
    post '/login',  to: 'users/sessions#create'
  end

  get "up" => "rails/health#show", as: :rails_health_check

  resources :users, only: [:index]
end
