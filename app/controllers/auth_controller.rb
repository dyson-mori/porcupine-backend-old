class AuthController < ApplicationController
  before_action :authenticate_request!

  def validate_token
    render json: {
      status: 200,
    }, status: :ok
  rescue => e
    render json: {
      status: 401,
    }, status: :unauthorized
  end
end
