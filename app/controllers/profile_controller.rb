class ProfileController < ApplicationController
  before_action :authenticate_request!

  def show
    render json: {
      message: "Bem-vindo ao seu perfil, #{current_user.email}!",
      user: current_user.as_json(only: [:id, :name, :email])
    }, status: :ok
  end
end