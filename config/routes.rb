Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      devise_for :users,
        controllers: {
          sessions: 'api/v1/users/sessions',
          registrations: 'api/v1/users/registrations'
        },
        defaults: { format: :json }

      # Custom routes
      post '/signup', to: 'users/registrations#create'
      post '/login', to: 'users/sessions#create'
      get '/profile', to: 'users#profile'
      get '/users', to: 'users#index'
    end
  end
end