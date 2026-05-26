# Etapa 10 — API Security Testing

## Contexto

Após publicar a API Lab no K3s, foi criada uma camada de testes automatizados para validar comportamento básico de segurança da API.

## Objetivo

Validar automaticamente status codes, autenticação simples e respostas esperadas dos endpoints da API Lab.

## Alvo

API Lab publicada via NodePort 30091.

## Arquivos criados

- scripts/api-security-tests.sh
- .github/workflows/api-security-tests.yml

## Testes implementados

- GET /health deve retornar 200.
- GET /api/public deve retornar 200.
- GET /api/private sem token deve retornar 401.
- GET /api/private com token inválido deve retornar 401.
- GET /api/private com token válido deve retornar 200.
- GET /api/users/1 com token válido deve retornar 200.
- GET /api/users/999 com token válido deve retornar 404.

## Estratégia

Os testes foram implementados inicialmente em shell script com curl, mantendo simplicidade e rastreabilidade.

O workflow foi criado de forma fragmentada, separado dos workflows de IaC Scan, Container Scan e DAST Baseline.

## Runner

O workflow usa self-hosted runner com acesso à rede interna do laboratório.

## Leitura DevSecOps

Esta etapa valida comportamento de API, não apenas disponibilidade.

Ela ajuda a detectar falhas como:

- endpoint privado acessível sem token;
- token inválido aceito indevidamente;
- status code incorreto;
- contrato básico de resposta quebrado;
- endpoint inexistente retornando sucesso indevido.

## Próxima ação

Evoluir os testes para validar IDOR, autorização por usuário, payloads inválidos e futuramente uma coleção Postman/Newman.

## Resultado final da validação

O workflow Lab DevSecOps | API Security Tests foi executado com sucesso no GitHub Actions usando self-hosted runner.

Resultado:

- Workflow executado manualmente via workflow_dispatch.
- API Lab acessível pelo runner.
- Testes de status code executados com sucesso.
- Validação de endpoint público concluída.
- Validação de endpoint privado sem token retornando 401.
- Validação de endpoint privado com token inválido retornando 401.
- Validação de endpoint privado com token válido retornando 200.
- Validação de usuário existente retornando 200.
- Validação de usuário inexistente retornando 404.

## Conclusão final

A Etapa 10 consolidou a camada inicial de API Security Testing no laboratório.

O laboratório agora possui validações fragmentadas por responsabilidade:

- IaC Scan para manifests e Dockerfile.
- Container Scan para imagens e dependências.
- DAST Baseline para comportamento HTTP da aplicação publicada.
- API Security Tests para contrato básico de autenticação, autorização simples e status codes.

Essa abordagem mantém a esteira mais limpa, auditável e alinhada com uma arquitetura DevSecOps profissional.
