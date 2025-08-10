Rails.application.routes.draw do
  get 'events/index'
  get 'events/show'
  get 'events/new'
  get 'events/edit'
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
resources :events
root "events#index"

end
