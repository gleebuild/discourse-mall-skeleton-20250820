# frozen_string_literal: true
# name: discourse-mall-skeleton-20250820
# about: Minimal Mall endpoints to verify front-back connectivity (hello-style)
# version: 0.0.1
# required_version: 3.0.0
# authors: ChatGPT

after_initialize do
  module ::Mallx; end

  class ::Mallx::Engine < ::Rails::Engine
    engine_name 'mallx'
    isolate_namespace Mallx
  end

  class ::Mallx::BaseController < ::ApplicationController
    layout 'no_ember_mallx'
    skip_before_action :ensure_logged_in, raise: false
    skip_before_action :redirect_to_login_if_required, raise: false
  end

  class ::Mallx::StoreController < ::Mallx::BaseController
    def index
      render :index
    end

    def admin
      raise Discourse::InvalidAccess.new unless current_user&.admin?
      render :admin
    end
  end

  Mallx::Engine.routes.draw do
    get '/' => 'store#index'
    get '/admin' => 'store#admin'
  end

  Discourse::Application.routes.append do
    mount ::Mallx::Engine, at: '/mall'
  end
end
