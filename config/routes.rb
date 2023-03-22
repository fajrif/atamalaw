Rails.application.routes.draw do
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  mount Ckeditor::Engine => '/ckeditor'
  # => devise routes
  devise_for :admin, :controllers => { :sessions => "admins/sessions" }

  # => Admin routes
  namespace :admins do
    root :to => 'dashboard#index'
    resources :attorneys do
			member do
				get "edit_photo" => "attorneys#edit_photo", :as => :edit_photo
				put "upload_photo" => "attorneys#upload_photo", :as => :upload_photo
			end
		end
    resources :events
    resources :industries
    resources :services
  end

	resources :attorneys, :only => [:index, :show]
	resources :industries, :only => [:index, :show]
	resources :services, :only => [:index, :show]
  resource :contact, :only => [:create]

	match 'news', to: 'events#index', via: :get
	match 'news/:id', to: 'events#show', as: :get_news, via: :get
	match 'about', to: 'home#about', via: :get
	match 'careers', to: 'home#careers', via: :get
	match 'thank_you', to: 'home#thank_you', via: :get
	match 'direct', to: 'contacts#direct', via: :post
  root :to => "home#index"
end
