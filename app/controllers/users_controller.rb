class UsersController < ApplicationController
  def index
    users = User.all
    render json: users
  end

  before_action :authenticate_request!

  def validate_token
    render json: { status: 200 }, status: :ok
  rescue => e
    render json: { status: 401 }, status: :unauthorized
  end

  def me
    render json: {
      message: "Bem-vindo ao seu perfil, #{current_user.email}!",
      user: current_user.as_json(only: [:id, :name, :email])
    }, status: :ok
  end

  private

  def authenticate!
    head :unauthorized unless current_user_from_token
  end
end
