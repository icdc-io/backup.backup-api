Rails.application.routes.draw do
  require "sidekiq/web"
  require "sidekiq/cron/web"

  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      get "/storages",        to: "storages#index"
      post "/storages",       to: "storages#create"
      get "/storages/:id",    to: "storages#show"
      put "/storages/:id",    to: "storages#update"
      delete "/storages/:id", to: "storages#destroy"

      get "/providers",     to: "providers#index"

      get "/schedules",     to: "schedules#index"
      get "/schedules/:id", to: "schedules#show"
      post "/schedules",    to: "schedules#create"
      put "/schedules/:id",     to: "schedules#update"
      delete "/schedules/:id",  to: "schedules#destroy"

      get "/jobs",          to: "jobs#index"
      get "/jobs/:id",       to: "jobs#show"

      get "/quotas", to: "quotas#index"
      post "/namespaces", to: "namespaces#create"
    end

    namespace :options do
      get "/compute-instances", to: "compute_instances#index"
    end
  end
end
