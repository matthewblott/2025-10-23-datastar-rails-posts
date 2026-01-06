Rails.application.routes.draw do
  get  "sign_in", to: "sessions#new"
  post "send_otp", to: "sessions#send_otp"
  get  "validate_otp", to: "sessions#validate_otp"
  post "sign_in", to: "sessions#create"
  post "sign_out", to: "sessions#destroy"

  resources :posts do
    collection do
      get :next_page
      post:validate
    end
  end

  get "foo", to: "home#foo"
  get "bar", to: "home#bar"
  get "baz", to: "home#baz"
  get "fubar", to: "home#fubar"

  get "about", to: "home#about"
  root "home#index"
end
