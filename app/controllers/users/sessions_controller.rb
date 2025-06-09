class Users::SessionsController < Devise::SessionsController
  respond_to :json

  def create
    super do |resource|
      Rails.logger.info "Usuário logado: #{resource.email}" if resource.present?
    end
  end

  private

  def respond_with(resource, _opts = {})
    token = request.env['warden-jwt_auth.token']

    if resource.persisted?
      cookies["porcupine-token"] = {
        value: token,
        # httponly: true,
        secure: Rails.env.production?,
        same_site: :lax,
        path: '/',
        expires: 1.hours.from_now
      }

      render json: {
        message: 'Login realizado com sucesso!',
        token: token,
      }, status: :ok
    else
      render_error(422, "Unprocessable Entity", "Algo deu de errado ao tentar criar o usuário!", resource)
    end
  end

  def render_error(status, status_text, message, resource)
    render json: {
      status: status,
      statusText: status_text,
      message: message,
      errors: resource.errors.full_messages
    }, status: status
  end

  def respond_to_on_destroy
    render json: {
      status: 200,
      statusText: 'OK',
      message: 'Logout realizado com sucesso!'
    }, status: :ok
  end
end
