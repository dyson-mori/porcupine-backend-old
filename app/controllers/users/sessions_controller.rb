class Users::SessionsController < Devise::SessionsController
  include JsonErrorResponder

  respond_to :json

  def create
    super do |resource|
      Rails.logger.info "Usuário logado: #{resource.email}" if resource.present?
    end
  end

  private

  def respond_with(resource, _opts = {})
    token = request.env['warden-jwt_auth.token']

    cookies["porcupine-token"] = {
      value: token,
      httpOnly: true,
      secure: Rails.env.production?,
      same_site: :lax,
      # path: '/profile',
      expires: 1.hour.from_now
    }

    if resource.persisted?
      render json: {
        message: 'Login realizado com sucesso!',
        token: token,
      }, status: :ok
    else
      json_api_error_response(422, "Unprocessable Entity", "Algo deu de errado ao tentar criar o usuário!")
    end
  end

  def respond_to_on_destroy
    render json: {
      status: 200,
      statusText: 'OK',
      message: 'Logout realizado com sucesso!'
    }, status: :ok
  end
end
