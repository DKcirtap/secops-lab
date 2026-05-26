# Etapa 17 — Consumo de Imagem GHCR no K3s

## Contexto

Após publicar a imagem da API Lab no GitHub Container Registry, a próxima evolução foi fazer o K3s consumir a imagem diretamente do registry.

Antes desta etapa, a API Lab utilizava imagem local importada manualmente no containerd do K3s.

## Objetivo

Atualizar o Deployment da API Lab para consumir a imagem publicada no GHCR usando imagePullSecret.

## Imagem configurada

ghcr.io/pddelta03/lab-devsecops-api-lab:0.2.0

## Secret utilizado

Foi criado um imagePullSecret no namespace lab-devsecops:

- ghcr-pull-secret

## Arquivo alterado

- 03-api-lab-deploy.yaml

## Alterações aplicadas

O Deployment da API Lab passou a usar:

- imagePullSecrets
- imagem publicada no GHCR
- tag versionada 0.2.0

## Validações realizadas

- Secret ghcr-pull-secret criado no namespace lab-devsecops.
- Deployment atualizado com imagem GHCR.
- Rollout concluído com sucesso.
- Pod api-lab em estado Running.
- Pod antigo removido após rollout.
- Endpoint /health retornando 200.
- Endpoint /api/public retornando 200.
- Endpoint /api/private sem token retornando 401.
- Endpoint /api/users/1 com user-token retornando 200.
- Endpoint /api/users/2 com user-token retornando 403.
- Workflow Lab DevSecOps | API Security Tests executado com sucesso.
- IaC Scan local com Trivy Config retornando 0 misconfigurations nos manifests e Dockerfile.

## Leitura DevOps

Esta etapa fecha o ciclo entre registry e cluster:

build -> scan -> push GHCR -> pull no K3s -> deploy -> validação

## Observação de segurança

O token usado para pull da imagem não foi versionado no repositório.

A credencial foi armazenada apenas como Kubernetes Secret no namespace do laboratório.

## Conclusão

A Etapa 17 consolidou o consumo de imagem versionada a partir de um registry real.

Com isso, o laboratório evoluiu de um fluxo local para um fluxo mais próximo de ambiente profissional, com imagem publicada, pull autenticado no cluster, rollout validado e testes de segurança pós-deploy.
