# async_audit

Projeto de estudo sobre arquitetura orientada a eventos utilizando Ruby on Rails, AWS SQS e AWS Lambda.

A aplicação publica eventos assíncronos em filas SQS e processa auditorias através de funções Lambda, explorando conceitos como:
- mensageria
- processamento assíncrono
- desacoplamento
- arquitetura orientada a eventos
- integração com serviços AWS

---

# Arquitetura

```text
Rails API
   ↓
SQS Queue
   ↓
AWS Lambda
   ↓
CloudWatch Logs
```

---

# Fluxo da aplicação

1. A API Rails recebe uma requisição para criação de usuário
2. O usuário é persistido no banco PostgreSQL
3. Um evento é publicado na fila SQS
4. A AWS Lambda é acionada automaticamente
5. A Lambda processa o evento
6. Logs são enviados para o CloudWatch

---

# Tecnologias utilizadas

## Backend

- Ruby 3.2
- Rails 7 API
- PostgreSQL
- RSpec
- FactoryBot

## AWS

- SQS
- Lambda
- IAM
- CloudWatch

---

# Conceitos praticados

- Event-Driven Architecture (EDA)
- Processamento assíncrono
- Producer / Consumer
- Service Objects
- Request Specs
- Integração com AWS SDK
- Mock de serviços externos
- IAM Users e IAM Roles
- Serverless

---

# Estrutura do projeto

```text
app/
  services/
    audit_events/
      publisher_service.rb

    users/
      create_service.rb
```

---

# Exemplo de evento publicado

```json
{
  "event_type": "user_created",
  "user_id": 1,
  "email": "marcelo@email.com"
}
```

---

# Como executar o projeto

## Clone o repositório

```bash
git clone <repository_url>
```

## Instale as dependências

```bash
bundle install
```

## Configure o banco

```bash
rails db:create
rails db:migrate
```

## Configure variáveis ambiente

Crie um arquivo `.env`:

```env
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key
AWS_REGION=us-east-1
AWS_SQS_QUEUE_URL=your_queue_url
```

## Execute a aplicação

```bash
rails s
```

---

# Executando testes

```bash
bundle exec rspec
```

---

# Exemplo de requisição

```bash
curl -X POST http://localhost:3000/users \
  -H "Content-Type: application/json" \
  -d '{
    "user": {
      "name": "Marcelo",
      "email": "marcelo@email.com"
    }
  }'
```

---

# Objetivo do projeto

Este projeto foi criado com foco em estudo e prática de:
- arquitetura distribuída
- mensageria
- integração cloud
- serviços serverless
- boas práticas em aplicações Ruby on Rails

---

# Melhorias futuras

- Dead Letter Queue (DLQ)
- Retry de mensagens
- Structured Logs
- Idempotência
- SNS Fanout
- Observabilidade
- Dockerização
- CI/CD

---

# Autor

Marcelo Martins
