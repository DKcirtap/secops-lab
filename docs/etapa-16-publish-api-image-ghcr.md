# Etapa 16 — Publicação da Imagem API Lab no GHCR

## Contexto

Até esta etapa, a API Lab era construída localmente na VM e importada manualmente para o containerd do K3s.

Esse modelo funciona para laboratório, mas não representa o fluxo profissional esperado em CI/CD.

## Objetivo

Criar um workflow para buildar, escanear e publicar a imagem da API Lab no GitHub Container Registry.

## Imagem publicada

ghcr.io/pddelta03/lab-devsecops-api-lab:0.2.0

## Workflow criado

.github/workflows/publish-api-image-ghcr.yml

Nome do workflow:

Lab DevSecOps | Publish API Image | GHCR

## Estratégia

O workflow é executado manualmente por workflow_dispatch e recebe a tag da imagem como input.

Fluxo executado:

1. Checkout do repositório.
2. Login no GHCR usando GITHUB_TOKEN.
3. Build da imagem da API.
4. Export da imagem para arquivo tar.
5. Trivy Image Scan antes da publicação.
6. Push da imagem para o GHCR.
7. Registro do resumo da publicação.

## Política de segurança

A imagem só é publicada se o Trivy não encontrar vulnerabilidades HIGH/CRITICAL corrigíveis.

## Leitura DevSecOps

Esta etapa conecta o build da aplicação com um registry real.

Com isso, o laboratório deixa de depender exclusivamente de imagem local e se aproxima de um fluxo mais profissional:

commit -> build -> scan -> publish image -> deploy

## Próxima ação

Executar o workflow no GitHub Actions, validar a publicação no GHCR e, em uma próxima etapa, configurar o K3s para consumir a imagem publicada.

## Resultado final da validação

O workflow Lab DevSecOps | Publish API Image | GHCR foi executado com sucesso no GitHub Actions.

Resultado:

- Checkout do repositório concluído.
- Login no GHCR realizado com GITHUB_TOKEN.
- Imagem da API Lab buildada com sucesso.
- Imagem exportada para scan com Trivy.
- Trivy Image Scan executado antes da publicação.
- Nenhuma vulnerabilidade HIGH/CRITICAL bloqueante identificada.
- Imagem publicada no GitHub Container Registry.
- Package validado no GitHub Packages.

## Conclusão final

A Etapa 16 consolidou a publicação da imagem da API Lab em um registry real.

Com isso, o laboratório evoluiu de um modelo local:

imagem local -> import manual no k3s

para um modelo mais profissional:

commit -> build -> scan -> publish image

Essa etapa prepara o laboratório para consumir imagens versionadas diretamente do GHCR em deployments Kubernetes.
