Rails.application.routes.draw do
  get "/contacts", to: "contacts#index"
  get "/contacts/new", to: "contacts#new", as: "new_contact"
  get "/contacts/:id", to: "contacts#show", as: "contact"
  get "/contacts/:id/edit", to: "contacts#edit", as: "edit_contact"
  post "/contacts", to: "contacts#create", as: "create_contact"
  patch "/contacts/:id", to: "contacts#update"
  delete "/contacts/:id", to: "contacts#destroy"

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
