# spec/requests/users_spec.rb
require 'rails_helper'

RSpec.describe 'Users API', type: :request do
  describe 'GET /users' do
    context 'when no users exist' do
      before do
        # Garante que não haja usuários no banco de dados antes deste teste
        User.destroy_all
        get users_path # Faz a requisição GET para /users
      end

      it 'returns a successful response' do
        expect(response).to have_http_status(:ok) # Verifica se o status HTTP é 200 OK
      end

      it 'returns an empty array' do
        json_response = JSON.parse(response.body)
        expect(json_response).to be_an(Array) # Verifica se o corpo da resposta é um Array
        expect(json_response).to be_empty      # Verifica se o array está vazio
      end
    end

    # context 'when users exist' do
    #   let!(:user1) { create(:user) } # Cria um usuário usando FactoryBot
    #   let!(:user2) { create(:user) } # Cria outro usuário para ter múltiplos

    #   before do
    #     get users_path # Faz a requisição GET para /users
    #   end

    #   it 'returns a successful response' do
    #     expect(response).to have_http_status(:ok)
    #   end

    #   it 'returns an array of users' do
    #     json_response = JSON.parse(response.body)
    #     expect(json_response).to be_an(Array)
    #     expect(json_response.count).to eq(2) # Verifica se retornou 2 usuários
        
    #     # Opcional: Verificar se os dados de um usuário específico estão presentes
    #     expect(json_response.map { |u| u['id'] }).to include(user1.id, user2.id)
    #     expect(json_response.map { |u| u['email'] }).to include(user1.email, user2.email)
    #   end
    # end
  end
end