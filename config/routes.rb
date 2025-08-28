Rails.application.routes.draw do
  devise_for :users
  get '/game', to: 'aqi_game#index'
  get 'chatbot/index'
  get 'home/index'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  root 'home#index' # Root path for the Power BI report page
  get 'chatbot', to: 'chatbot#index' # Route for the chatbot page
  post '/chatbot/send_message', to: 'chatbot#send_message'
  

  # Defines the root path route ("/")
  # root "posts#index"
end
