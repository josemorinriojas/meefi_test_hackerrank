Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  resources :trades, only: [:create, :show, :index] do
    member do
      delete :delete_not_allowed
      put :put_not_allowed
      patch :patch_not_allowed
    end
  end

  # Override the default member routes to return 405 for DELETE, PUT, PATCH
  delete '/trades/:id', to: 'trades#delete_not_allowed'
  put '/trades/:id', to: 'trades#put_not_allowed'
  patch '/trades/:id', to: 'trades#patch_not_allowed'
end
