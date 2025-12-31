Rails.application.routes.draw do
  resources :posts do
    collection do
      get :next_page
    end
  end

  get "foo", to: "home#foo"
  get "bar", to: "home#bar"
  get "baz", to: "home#baz"
  get "fubar", to: "home#fubar"

  root "home#index"
end
