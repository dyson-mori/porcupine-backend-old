# Ruby on Rails 7.2
Criar uma aplicação fullstack simples com autenticação JWT utilizando Devise no backend Rails e login manual no frontend Next.js 15, com foco em TDD em ambas as partes.

## Passo a Passo
**Primeiro passo**, instale todas as dependencias necessárias com esse comando
```
bundle install
```

Abra o 🐳Docker e no seu terminal execute esse comando a baixo.
```
  docker run --name porcupine-backend \
    -e POSTGRES_PASSWORD=senha123 \
    -e POSTGRES_USER=meuusuario \
    -e POSTGRES_DB=meubanco \
    -p 5432:5432 \
    -d postgres
```

Com o projeto e docker abertos, execute a criação do banco de dados
```
  rails db:create
  rails db:migrate
```

Gerar um modelo para salvar os dados.
```
rails g model User name:string email:string senha:string
rails db:migrate
```

criando as migrate
```
rails g migration AddNomeAndPasswordDigestToUsers nome:string password_digest:string
rails db:migrate
```

Criar o controller da API
```
rails g controller Users
```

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
