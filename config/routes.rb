Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  mount Ckeditor::Engine => '/ckeditor'
  # => devise routes
  devise_for :admin, :controllers => { :sessions => "admins/sessions" }

  # => Admin routes
  namespace :admins do
    root :to => 'dashboard#index'
		resources :admins do
			collection do
				get "change_password" => "admins#change_password", :as => :change_password
				put "update_password" => "admins#update_password", :as => :update_password
			end
		end
    resources :attorneys do
			member do
				get "edit_photo" => "attorneys#edit_photo", :as => :edit_photo
				put "upload_photo" => "attorneys#upload_photo", :as => :upload_photo
			end
		end
    resources :events
    resources :industries
    resources :services
    resources :contacts, only: [:index, :show, :destroy]
  end

  resource :contact, :only => [:show, :create]

	match 'team', to: 'attorneys#index', via: :get
	match 'team/:id', to: 'attorneys#show', via: :get, as: :get_team

	match 'publications', to: 'events#index', via: :publications
	match 'publications/:id', to: 'events#show', via: :get, as: :get_publication

	match 'main-services', to: 'services#index', via: :get
	match 'main-services/:id', to: 'services#show', via: :get, as: :get_main_service

	match 'other-services', to: 'industries#index', via: :get
	match 'other-services/:id', to: 'industries#show', via: :get, as: :get_other_service

	match 'about', to: 'home#about', via: :get
	match 'partners', to: 'home#partners', via: :get
	#match 'terms', to: 'home#terms', via: :get, as: :terms
	#match 'privacy', to: 'home#privacy', via: :get, as: :privacy
  root :to => "home#index"
end
