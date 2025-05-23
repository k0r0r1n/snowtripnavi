Rails.application.routes.draw do
  root 'snowtripnavis#index'

  get '/gunma_ski_diagnosis', to: 'gunma_ski_diagnosis#index', as: 'gunma_ski_diagnosis'
  post '/gunma_ski_diagnosis/result', to: 'gunma_ski_diagnosis#result', as: 'gunma_ski_diagnosis_result' # POSTであることを確認
  
  devise_for :users

  resource :user, only: [:show] # マイページへのルーティング (必要に応じて resources :users に変更)
  resources :snowtripnavis

  get "gunma_ski_diagnosis/ranking", to: "gunma_ski_diagnosis#ranking", as: "gunma_ski_diagnosis_ranking"

  get "gunma_ski_diagnosis/beginner", to: "gunma_ski_diagnosis#beginner", as: "gunma_ski_diagnosis_beginner"
resources :reviews, only: [:new, :create, :index]



end
