module Api
  module V1
    module Users
      class SessionsController < ApplicationController
        skip_before_action :authenticate_request, only: [:create]

        def create
          user = User.find_by_email(params[:email])
          if user&.valid_password?(params[:password])
            token = user.generate_jwt
            render json: { user: user, token: token }, status: :ok
          else
            render json: { error: 'Invalid email or password' }, status: :unauthorized
          end
        end
      end
    end
  end
end