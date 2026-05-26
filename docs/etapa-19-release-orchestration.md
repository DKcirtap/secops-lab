# Etapa 19 — Release Orchestration

## Contexto

Após criar workflows fragmentados para SCA, IaC Scan, Container Scan, publicação no GHCR, deploy no K3s, API Security Tests e Infra/Runtime Inventory, foi criada uma esteira de orquestração de release.

## Objetivo

Criar um workflow manual que execute a sequência completa de promoção controlada da API Lab.

## Workflow criado

.github/workflows/release-orchestration.yml

Nome:

Lab DevSecOps | Release Orchestration

## Estratégia

A orquestração é executada manualmente via workflow_dispatch e recebe:

- image_tag
- target_url

## Fluxo executado

1. Release preflight.
2. SCA Python Dependencies.
3. IaC Scan com Trivy Config.
4. Build da imagem da API.
5. Trivy Image Scan.
6. Push da imagem para GHCR.
7. Deploy da imagem no K3s.
8. Rollout validation.
9. Smoke test no /health.
10. API Security Tests.
11. Infra/Runtime Inventory.
12. Publicação de artifacts de evidência.

## Política

A release falha se qualquer etapa crítica falhar:

- SCA vulnerável.
- IaC Scan com HIGH/CRITICAL.
- Container Scan com HIGH/CRITICAL corrigível.
- Falha no push para GHCR.
- Falha no acesso ao K3s.
- Falha no imagePullSecret.
- Rollout quebrado.
- Health check diferente de 200.
- API Security Tests quebrado.
- Runtime Inventory quebrado.

## Leitura DevOps

Esta etapa não substitui os workflows fragmentados.

Ela cria uma camada de coordenação para executar a ordem completa de release mantendo rastreabilidade e evidência.

## Fluxo mental

SCA -> IaC Scan -> Build -> Container Scan -> Publish GHCR -> Deploy K3s -> API Security Tests -> Runtime Inventory

## Recomendação operacional

Não reutilizar tags de imagem para releases diferentes.

Para cada execução, usar tags rastreáveis, por exemplo:

- 0.2.0-release-1
- 0.2.0-release-2
- 0.2.1
- sha-<commit>

## Próxima ação

Executar o workflow no GitHub Actions, validar artifacts gerados e registrar a evidência final da release.
