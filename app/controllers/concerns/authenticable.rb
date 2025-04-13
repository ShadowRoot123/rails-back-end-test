module Authenticable
    def authenticate_request
      header = request.headers['Authorization']
      token = header.split(' ').last if header
      begin
        decoded = JwtToken.decode(token)
        @current_user = User.find(decoded[:user_id])
      rescue ActiveRecord::RecordNotFound, JWT::DecodeError
        render json: { error: 'Unauthorized' }, status: :unauthorized
      end
    end
  end