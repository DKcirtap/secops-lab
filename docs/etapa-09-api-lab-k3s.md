# Etapa 09 — API Lab no K3s para API Security

## Contexto

Após validar IaC Scan, Container Scan, DAST Baseline e hardening HTTP no Nginx, foi criada uma API simples de laboratório para permitir estudos práticos de API Security.

## Objetivo

Publicar uma API controlada no K3s com endpoints básicos para validação de autenticação, status code, contrato de resposta e futuros testes automatizados.

## Estrutura criada

- api-lab/app.py
- api-lab/requirements.txt
- api-lab/Dockerfile
- 03-api-lab-deploy.yaml
- 04-api-lab-service.yaml

## Endpoints criados

- GET /health
- GET /api/public
- GET /api/private
- GET /api/users/1
- GET /api/users/2
- GET /api/users/999

## Validações funcionais

A API foi buildada, importada no containerd do K3s e publicada via NodePort 30091.

Validações realizadas:

- /health retornou 200.
- /api/public retornou 200.
- /api/private sem token retornou 401 Unauthorized.
- /api/private com token de laboratório retornou 200.
- /api/users/1 com token retornou 200.
- /api/users/2 com token retornou 200.
- /api/users/999 com token retornou 404 Not Found.

## Resultado inicial do Container Scan

A primeira imagem criada foi:

api-lab:0.1.0

O Trivy identificou uma vulnerabilidade HIGH na dependência Python Starlette.

Achado:

- Pacote: starlette
- Versão vulnerável: 0.41.3
- CVE: CVE-2025-62727
- Severidade: HIGH
- Status: fixed
- Versão corrigida indicada: 0.49.1
- Tipo: DoS via Range header merging

## Diagnóstico DevSecOps

A validação mostrou que o manifesto Kubernetes, o Dockerfile e a imagem base Alpine estavam sem misconfigurations ou vulnerabilidades HIGH/CRITICAL.

Porém, uma dependência Python instalada dentro da imagem possuía vulnerabilidade conhecida.

Isso reforça a separação entre camadas:

- IaC Scan valida manifests e Dockerfile.
- Container Scan valida imagem e pacotes do sistema.
- SCA valida dependências da aplicação dentro do container.

## Correção aplicada

A dependência vulnerável foi corrigida atualizando o FastAPI, permitindo que uma versão compatível e corrigida do Starlette fosse instalada.

Alteração aplicada:

- fastapi==0.115.6 para fastapi==0.136.1
- api-lab:0.1.0 para api-lab:0.1.1

## Resultado após correção

A imagem api-lab:0.1.1 foi buildada e escaneada novamente com Trivy.

Resultado:

- Alpine: 0 vulnerabilidades HIGH/CRITICAL.
- Dependências Python: 0 vulnerabilidades HIGH/CRITICAL.
- Starlette atualizado para versão sem o achado anterior.
- Rollout no K3s concluído com sucesso.
- API continuou funcional após a correção.

## Conclusão

A Etapa 09 criou a base prática para API Security Testing.

Além de publicar uma API funcional no K3s, a etapa demonstrou um ciclo real de DevSecOps:

1. Build da aplicação.
2. Publicação no cluster.
3. Teste funcional.
4. Container Scan.
5. Identificação de dependência vulnerável.
6. Atualização controlada da dependência.
7. Rebuild da imagem.
8. Novo scan de segurança.
9. Novo rollout.
10. Revalidação funcional.

## Próxima ação

Criar testes automatizados de API Security para validar status codes, autenticação e respostas esperadas.
