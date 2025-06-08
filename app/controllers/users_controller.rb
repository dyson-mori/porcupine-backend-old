class UsersController < ApplicationController
  def index
    users = User.all
    render json: users
  end

  def create
    user = User.new(user_params)

    if user.save
      render json: user, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def user_params
    {
      nome: params[:user][:nome],
      email: params[:user][:email],
      password: params[:user][:senha] # password será convertido para password_digest automaticamente
    }
  end
end
