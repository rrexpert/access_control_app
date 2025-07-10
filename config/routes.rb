Rails.application.routes.draw do
  devise_for :users
  resources :organizations, only: [:index, :show, :new, :create] do
    collection do
      get :explore
    end
    member do
      get :analytics
    end

    resources :memberships, only: [:create] do
      member do
        patch :approve
        patch :reject
        patch :update_role
      end
    end

    resources :participation_spaces do
      resources :activities
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "organizations#index"
end
