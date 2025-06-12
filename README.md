# Teste Técnico Pleno II • Ruby on Rails 7.2
Durante o desenvolvimento dessa aplicação, acabei criando o nome de Porcupine.

### Instalando os Pacotes
Abra o `terminal` e execute `bundle install` para instalar todas as dependências do projeto.

### Criando o Banco de Dados
Com o `terminal` aberto, execute primeiro `rails db:create` e depois `rails db:migrate`.

### Criando Chaves de Segurança
Com o `terminal` aberto, execute nessa ordem:
  - `EDITOR="code --wait" rails credentials:edit --environment production` e será aberto uma tela e você adicionará `jwt_secret: "632-874-698-412-789-123-456-965"`

### Criando o Banco para Testes
Com o `terminal` aberto, execute esse comando `rails db:create RAILS_ENV=test` em seguida execute `rails db:test:prepare`.

volte ao `terminal` e execute `EDITOR="code --wait" rails credentials:edit --environment test` para criar as variáveis de teste
jwt_secret: "963-741-852-159-753-852"

para garantir que as migrações sejam aplicadas especificamente ao seu banco de dados de teste `bin/rails db:test:prepare`

### Quinta Etapa
Em seguida execute o comando `rails db:migrate` para criar as tabelas no `🐳Docker`.

### Sexta Etapa
Execute `rails server` e pronto, o servidor será rodado na porta `3333`, `http://localhost:3333/`


## Testes

`bundle exec rspec --format documentation`

## ✖️ Taks ✔️
- [✔️] Registrar o usuário e retornar um token JWT.
- [✔️] Valida e retorna o JWT.
- [✔️] Usar Devise com JWT.
- [✔️] Implementar TDD com RSpec.
- [✔️] Endpoints necessários:
  - [✔️] POST /signup
  - [✔️] POST /login
  - [✔️] GET /me (requer autenticação via JWT)

## 🧪 TDD e Testes

- [✔️] Rails (RSpec)
- [✔️] Testar criação de usuário
- [✔️] Testar login e geração de JWT
- [✔️] Testar rota /me com e sem token
