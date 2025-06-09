# Teste Técnico Pleno II • Ruby on Rails 7.2
Durante o desenvolvimento dessa aplicação, acabei criando o nome de Porcupine.

### Primeiro Etapa
Abra o `terminal` e execute `bundle install` para instalar todas as dependências do projeto.

### Segunda Etapa
Abra o `🐳Docker` e no seu `terminal` execute esse comando a baixo.
```docker
  docker run --name porcupine-backend \
    -e POSTGRES_PASSWORD=senha123 \
    -e POSTGRES_USER=meuusuario \
    -e POSTGRES_DB=meubanco \
    -p 5432:5432 \
    -d postgres
```

### Terceira Etapa
Criaremos a chave para o JWT, abra o `terminal` e execute esse comando a baixo

`EDITOR="code --wait" bin/rails credentials:edit`

em seguida uma nova tela será aberta e você adicionará as chaves `development` e `production` duas linhas a baixo de outro `secret_key`
```json
  development:
    jwt_secret: "159-753-852-963-741-852"

  production:
    jwt_secret: "741-852-963-123-456-789"
```

### Quarta Etapa
Em seguida execute o comando `rails db:migrate` para criar as tabelas no `🐳Docker`.

### Quinta Etapa
Execute `rails server` e pronto, o servidor será rodado na porta `3333`

`http://localhost:3333/`


## ✖️ Taks ✔️
- [✔️] Registrar o usuário e retornar um token JWT.
- [✔️] Valida e retorna o JWT.
- [✔️] Usar Devise com JWT.
- [✖️] Implementar TDD com RSpec.
- [✔️] Endpoints necessários:
  - [✔️] POST /signup
  - [✔️] POST /login
  - [✔️] GET /me (requer autenticação via JWT)

## 🧪 TDD e Testes

- [✖️] Rails (RSpec)
- [✖️] Testar criação de usuário
- [✖️] Testar login e geração de JWT
- [✖️] Testar rota /me com e sem token
- [✖️] Next.js (Jest + React Testing Library)
- [✖️] Testar comportamento dos formulários (signup, login)
- [✖️] Testar redirecionamento após login
- [✖️] Testar acesso protegido à página /profile
