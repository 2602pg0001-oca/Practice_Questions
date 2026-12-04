Rails.application.routes.draw do
  devise_for :users

  root "pages#index"

  get "my_page", to: "mypages#show", as: :my_page
end