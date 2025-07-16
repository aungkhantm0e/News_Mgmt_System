Rails.application.routes.draw do
  get "sessions/new"
  get "sessions/create"
  get "sessions/destroy"
  get "users/new"
  get "users/create"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  get 'articles/list'
  get 'articles/new'
  post 'articles/create'
  patch 'articles/update'
  get 'articles/list'
  get 'articles/show'
  get 'articles/edit'
  delete 'articles/delete'
  get 'articles/update'
  get 'articles/cat_articles'
  get 'articles/search'

  #articles
  get "cat_articles", to: 'articles#cat_articles'


  # login and session
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  get "admin", to: "articles#admin"

  #categories routes
  resources :categories

  resources :users, only: [:new, :create]
  resources :articles do
    member do
      get :hide
      get :unhide
    end
    resources :comments, only: [ :create ]
  end
  root "articles#list"

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#show"
end
