class Users::SessionsController < Devise::SessionsController
  respond_to :json

  def create
    super do |resource|
      puts "Usuário logado: #{resource.email}" if resource.present?
    end
  end

  private

  def respond_with(resource, _opts = {})
    token = request.env['warden-jwt_auth.token']

    if resource.persisted?
      render json: {
        message: 'Login realizado com sucesso!',
        token: token
      }, status: :ok
    else
      render json: {
        message: 'Falha ao tentar realizar o login, tente novamente!',
        error: 'Login failed. Invalid credentials.'
      }, status: :unauthorized
    end
  end

  def respond_to_on_destroy
    render json: { message: "Logged out successfully." }, status: :ok
    # if current_user
    #   render json: { message: "Logged out successfully." }, status: :ok
    # else
    #   render json: { error: "User has to be logged in first." }, status: :unauthorized
    # end
  end
end
