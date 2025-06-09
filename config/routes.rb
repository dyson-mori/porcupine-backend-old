Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations',
  }, defaults: { format: :json }

  devise_scope :user do
    get '/me', to: 'profile#show'
    post '/signup', to: 'users/registrations#create'
    post '/login',  to: 'users/sessions#create'
  end

  get "up" => "rails/health#show", as: :rails_health_check

  resources :users, only: [:index]
end
