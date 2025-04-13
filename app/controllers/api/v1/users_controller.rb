module Api
  module V1
    class UsersController < ApplicationController
      before_action :authenticate_request

      def profile
        render json: @current_user
      end

      def index
        users = User.all
        render json: users
      end
    end
  end
end