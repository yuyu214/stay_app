Rails.application.routes.draw do
  root "rooms#search"

  devise_for :users

  resource :profile, only: [:show, :edit, :update]

  resource :account, only: [:show, :edit, :update]

  resources :rooms do
    collection do
      get :search
    end
  end

  resources :reservations do
    post :confirm, on: :collection
  end

  resources :facilities, only: [:index, :show, :new, :create]
  resources :schedules
end

