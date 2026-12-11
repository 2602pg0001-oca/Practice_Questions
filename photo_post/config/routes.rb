
Rails.application.routes.draw do
  devise_for :users

  get "mypage", to: "mypages#show", as: :mypage
  get "mypage/edit", to: "mypages#edit", as: :edit_mypage
  patch "mypage", to: "mypages#update"

  resources :posts

  root to: redirect("/users/sign_in")
end
