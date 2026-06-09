# frozen_string_literal: true

Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      devise_for :users,
                 path: "",
                 path_names: {
                   sign_in: "login",
                   sign_out: "logout",
                   registration: "signup"
                 },
                 controllers: {
                   sessions: "api/v1/users/sessions",
                   registrations: "api/v1/users/registrations"
                 }

      # Current authenticated user
      get "me", to: "users#me"

      # Admin-only user management
      namespace :admin do
        resources :users, only: %i[
          index
          show
          create
          update
          destroy
        ]
      end
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

  get "*path",
      to: "fallback#index",
      constraints: ->(req) { !req.xhr? && req.format.html? }
end