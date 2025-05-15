Rails.application.routes.draw do
  devise_for :users

  root 'snowtripnavis#index' # アプリケーションのルートをレビュー一覧に設定
  resources :snowtripnavis
  # 他のルーティングがあればここに記述
end

