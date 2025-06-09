class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  before_action :ensure_json_request

  def create
    build_resource(sign_up_params)

    if resource.save
      render json: {
        message: 'Usuário registrado com sucesso!',
      }, status: :created
    else
      render json: {
        message: 'Algo deu de errado ao tentar criar o usuário!',
        error: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  private

  def sign_up_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Usuário registrado com sucesso!'
      }, status: :created
    else
      render json: {
        message: 'Algo deu de errado! - respond_with',
        error: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end


  # Mantenha este método se você usa `before_action :ensure_json_request`
  def ensure_json_request
    request.format = :json
  end
end
