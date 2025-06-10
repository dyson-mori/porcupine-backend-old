# Teste Técnico Pleno II • Ruby on Rails 7.2
Durante o desenvolvimento dessa aplicação, acabei criando o nome de Porcupine.

### Primeiro Etapa
Abra o `terminal` e execute `bundle install` para instalar todas as dependências do projeto.

### Segunda Etapa
Com o `terminal` aberto, execute primeiro ```rails db:create``` e depois ```rails db:migrate```

### Terceira Etapa
Com o `terminal` aberto, execute esse comando `rails db:create RAILS_ENV=test` em seguida execute `rails db:test:prepare`.

### Quarta Etapa
Com o `terminal` aberto, execute nessa ordem com muita calma:

`EDITOR="code --wait" bin/rails credentials:edit` em seguida você adicionará suas chaves nessa ordem

```json
  ...

  development:
    jwt_secret: "159-753-852-963-741-852"

  production:
    jwt_secret: "741-852-963-123-456-789"
```

volte ao `terminal` e execute `EDITOR="code --wait" rails credentials:edit --environment test` para criar as variaveis de teste

```json
  ...

  development:
    jwt_secret: "963-741-852-159-753-852"

  production:
    jwt_secret: "123-456-789-741-852-963"
```

para garantir que as migrações sejam aplicadas especificamente ao seu banco de dados de teste `bin/rails db:test:prepare`

### Quinta Etapa
Em seguida execute o comando `rails db:migrate` para criar as tabelas no `🐳Docker`.

### Sexta Etapa
Execute `rails server` e pronto, o servidor será rodado na porta `3333`, `http://localhost:3333/`


## Testes

`bundle exec rspec`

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
- [✖️] Testar criação de usuário
- [✖️] Testar login e geração de JWT
- [✖️] Testar rota /me com e sem token
- [✖️] Next.js (Jest + React Testing Library)
- [✖️] Testar comportamento dos formulários (signup, login)
- [✖️] Testar redirecionamento após login
- [✖️] Testar acesso protegido à página /profile
