# Etapa 18 — Deploy Automatizado da API Lab no K3s

## Contexto

Após publicar a imagem da API Lab no GHCR e validar o consumo dessa imagem pelo K3s com imagePullSecret, foi criada uma automação de deploy para atualizar a API Lab no cluster.

## Objetivo

Criar um workflow manual para realizar deploy da API Lab no K3s usando imagem versionada publicada no GHCR.

## Workflow criado

.github/workflows/deploy-api-lab-k3s.yml

Nome:

Lab DevSecOps | Deploy API Lab | K3s

## Estratégia

O workflow é executado manualmente via workflow_dispatch e recebe:

- image_tag
- target_url

Com isso, é possível escolher qual tag da imagem publicada no GHCR será aplicada no Deployment.

## Fluxo executado

1. Checkout do repositório.
2. Validação de acesso ao kubectl.
3. Validação da existência do imagePullSecret ghcr-pull-secret.
4. Aplicação dos manifests Kubernetes da API.
5. Atualização da imagem do Deployment para a tag informada.
6. Validação do rollout.
7. Coleta de evidências do deploy.
8. Validação da imagem em execução.
9. Smoke test no endpoint /health.
10. Execução dos API Security Tests.
11. Publicação de artifact com evidências do deploy.

## Imagem utilizada

ghcr.io/pddelta03/lab-devsecops-api-lab:<image_tag>

## Segurança

O workflow não armazena token do GHCR.

O pull da imagem é feito pelo K3s usando o Kubernetes Secret ghcr-pull-secret criado previamente no namespace lab-devsecops.

## Leitura DevOps

Esta etapa conecta registry e cluster em uma automação de entrega controlada:

build -> scan -> publish GHCR -> deploy K3s -> rollout -> smoke test -> API Security Tests

## Política inicial

O deploy é manual e controlado.

A automação falha se:

- o runner não acessar o cluster;
- o imagePullSecret não existir;
- o rollout falhar;
- a imagem aplicada for diferente da esperada;
- o endpoint /health não retornar 200;
- os testes de API Security falharem.

## Próxima ação

Executar o workflow no GitHub Actions e registrar a evidência da validação.

## Resultado final da validação

O workflow Lab DevSecOps | Deploy API Lab | K3s foi executado com sucesso no GitHub Actions usando self-hosted runner.

Resultado:

- Acesso ao cluster K3s validado.
- Namespace lab-devsecops validado.
- imagePullSecret ghcr-pull-secret validado.
- Manifests Kubernetes da API aplicados.
- Imagem da API atualizada a partir do GHCR.
- Rollout do deployment api-lab concluído com sucesso.
- Imagem em execução validada contra a imagem esperada.
- Smoke test do endpoint /health executado com sucesso.
- API Security Tests executados com sucesso.
- Artifact api-lab-deploy-reports gerado com evidências do deploy.

## Evidências geradas

O artifact api-lab-deploy-reports foi publicado ao final da execução contendo arquivos de evidência do deployment, pods, service, EndpointSlices, events e imagem atual em execução.

## Conclusão final

A Etapa 18 consolidou o deploy automatizado da API Lab no K3s.

Com essa etapa, o laboratório passou a cobrir o fluxo completo de entrega controlada:

build -> scan -> publish GHCR -> deploy K3s -> rollout -> smoke test -> API Security Tests -> artifact de evidência

Essa automação representa um padrão mais próximo de uma esteira profissional de CD controlado, mantendo validação pós-deploy e rastreabilidade operacional.
