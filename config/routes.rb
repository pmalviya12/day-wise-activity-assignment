Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
    resources :users, only: [] do
      get 'progress', to: 'users#progress'
    end
  
    resources :programs, only: [] do
      get 'days/:day/activities', to: 'programs#day_activities'
    end
  
    post 'activities/:id/complete', to: 'activities#complete'
  end