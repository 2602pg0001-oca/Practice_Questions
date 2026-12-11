Rails.application.routes.draw do
  devise_for :users

  root "pages#index"

  resources :posts
  resources :favorites

  get "my_page", to: "mypages#show", as: :my_page
  get "my_page/edit", to: "mypages#edit", as: :edit_my_page
  patch "my_page", to: "mypages#update"
end