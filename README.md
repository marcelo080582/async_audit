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

- Ruby 4,0.2
- Rails 8.1.3 API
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

# Configuração AWS

## Criando a fila SQS

1. Acesse o console AWS SQS
2. Clique em `Create Queue`
3. Escolha `Standard Queue`
4. Defina o nome da fila:

```text
async-audit-events
```

5. Mantenha as configurações padrão
6. Clique em `Create Queue`
7. Copie a Queue URL gerada

Exemplo:

```text
https://sqs.us-east-1.amazonaws.com/123456789/async-audit-events
```

---

# Criando usuário IAM

1. Acesse o console AWS IAM
2. Clique em `Create user`
3. Defina o nome:

```text
async-audit-app
```

4. Escolha:
   - `Attach policies directly`

5. Adicione a policy:

```text
AmazonSQSFullAccess
```

6. Finalize a criação do usuário

---

# Criando Access Key

1. Abra o usuário criado
2. Vá em:
   - `Security credentials`
3. Clique em:
   - `Create access key`
4. Escolha:
   - `Local code`

5. Gere a Access Key

Você receberá:

```text
AWS_ACCESS_KEY_ID
AWS_SECRET_ACCESS_KEY
```

---

# Configurando variáveis ambiente

Crie um arquivo `.env`:

```env
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key
AWS_REGION=us-east-1
AWS_SQS_QUEUE_URL=your_queue_url
```

---

# Criando a AWS Lambda

1. Acesse o console AWS Lambda
2. Clique em:
   - `Create function`

3. Escolha:
   - `Author from scratch`

4. Nome da função:

```text
async-audit-consumer
```

5. Runtime:

```text
Ruby 3.2
```

6. Clique em:
   - `Create function`

---

# Configurando trigger SQS

1. Dentro da Lambda clique em:
   - `Add Trigger`

2. Escolha:
   - `SQS`

3. Selecione a fila:

```text
async-audit-events
```

4. Clique em:
   - `Add`

---

# Permissões da Lambda

Ao adicionar o trigger SQS, pode ocorrer o erro:

```text
The function execution role does not have permissions to call ReceiveMessage on SQS
```

Para resolver:

1. Vá em:
   - `Configuration`
   - `Permissions`

2. Abra a `Execution Role` da Lambda

3. Clique em:
   - `Add permissions`
   - `Attach policies`

4. Adicione a policy:

```text
AWSLambdaSQSQueueExecutionRole
```

Essa policy permite que a Lambda:
- receba mensagens do SQS
- delete mensagens processadas
- consulte atributos da fila

---

# Código da Lambda

```ruby
require 'json'

def lambda_handler(event:, context:)
  event['Records'].each do |record|
    message = JSON.parse(record['body'])

    puts(
      "[AUDIT EVENT] " \
      "event_type=#{message['event_type']} " \
      "user_id=#{message['user_id']} " \
      "email=#{message['email']}"
    )
  end
end
```

---

# CloudWatch Logs

Os logs da Lambda podem ser visualizados em:

```text
CloudWatch → Log Groups → /aws/lambda/async-audit-consumer
```

---

# Fluxo final da arquitetura

```text
Rails API
   ↓
AWS SQS
   ↓
AWS Lambda
   ↓
CloudWatch Logs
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
