# Etapa 05 — Container Scan com Trivy Image

## Contexto

Após a validação do IaC Scan com Trivy Config e o hardening do manifesto Kubernetes, foi iniciada a análise da imagem de container utilizada pelo laboratório.

A imagem analisada foi:

nginxinc/nginx-unprivileged:1.27-alpine

## Objetivo

Validar se a imagem executada pelo Deployment nginx-lab possui vulnerabilidades conhecidas HIGH ou CRITICAL.

## Comando executado

docker run --rm \
  aquasec/trivy:0.69.3 image \
  --severity HIGH,CRITICAL \
  --ignore-unfixed \
  --format table \
  nginxinc/nginx-unprivileged:1.27-alpine

## Resultado inicial

O Trivy detectou vulnerabilidades na imagem analisada.

Resumo:

- Total de vulnerabilidades: 33
- HIGH: 27
- CRITICAL: 6
- Sistema base detectado: Alpine 3.21.3
- Pacotes com correções disponíveis: sim

## Principais bibliotecas afetadas

- libcrypto3
- libssl3
- libxml2
- libpng
- libexpat
- musl
- nghttp2-libs
- zlib

## Diagnóstico DevSecOps

A etapa anterior validou que o manifesto Kubernetes estava endurecido. Porém, o Container Scan demonstrou que o artefato executado pelo manifesto ainda possui vulnerabilidades conhecidas em pacotes do sistema operacional da imagem.

Isso demonstra a separação correta entre camadas:

- IaC Scan valida o manifesto Kubernetes.
- Container Scan valida a imagem executada.
- Uma configuração Kubernetes segura não garante que a imagem esteja livre de CVEs.

## Decisão técnica

A imagem nginxinc/nginx-unprivileged:1.27-alpine não deve ser tratada como baseline final do laboratório enquanto possuir vulnerabilidades HIGH/CRITICAL corrigíveis.

A próxima ação será testar tags mais novas da imagem nginx unprivileged ou outra imagem equivalente, buscando reduzir ou eliminar vulnerabilidades HIGH/CRITICAL com correção disponível.

## Próxima ação

Testar imagens candidatas com Trivy Image, escolher a melhor opção, atualizar o manifesto Kubernetes e validar o rollout no k3s.

## Teste de imagens candidatas

Após o scan inicial da imagem nginxinc/nginx-unprivileged:1.27-alpine, foram testadas versões mais novas da imagem.

Resultados observados:

- nginxinc/nginx-unprivileged:1.28-alpine
  - HIGH: 18
  - CRITICAL: 2
  - Decisão: não utilizar como baseline.

- nginxinc/nginx-unprivileged:1.29-alpine
  - HIGH: 0
  - CRITICAL: 0
  - Decisão: imagem escolhida para o laboratório.

- nginxinc/nginx-unprivileged:stable-alpine
  - HIGH: 0
  - CRITICAL: 0
  - Decisão: não utilizar como baseline principal por ser tag móvel.

## Decisão técnica

A imagem escolhida foi nginxinc/nginx-unprivileged:1.29-alpine.

Motivos:

- Mantém o padrão unprivileged necessário para o hardening Kubernetes.
- Reduz vulnerabilidades HIGH/CRITICAL para zero no scan local.
- Usa tag versionada, mais rastreável do que stable-alpine.
- Preserva compatibilidade com execução não-root e porta interna 8080.

## Próxima ação

Atualizar o manifesto 01-nginx-lab.yaml para usar nginxinc/nginx-unprivileged:1.29-alpine, validar o rollout no k3s, testar o acesso HTTP e criar um workflow de Container Scan para automatizar essa validação.

## Resultado final da esteira

Após a atualização do manifesto para a imagem nginxinc/nginx-unprivileged:1.29-alpine, foi criado o workflow Lab DevSecOps | Container Scan | Trivy.

O workflow foi executado com sucesso no GitHub Actions.

Resultado final:

- Imagem extraída automaticamente do manifesto Kubernetes.
- Trivy Image Scan executado com sucesso.
- Nenhuma vulnerabilidade HIGH/CRITICAL bloqueante encontrada.
- Artifact trivy-container-report gerado com sucesso.
- Gate Fail on HIGH/CRITICAL Container findings foi ignorado corretamente.
- Step Container Scan approved executado com sucesso.
- Workflow finalizado com status Success.

## Conclusão final

A Etapa 05 validou a camada de segurança da imagem de container utilizada pelo laboratório.

O ciclo demonstrou:

1. Uma imagem funcional pode possuir CVEs HIGH/CRITICAL.
2. O Container Scan é uma camada diferente do IaC Scan.
3. A imagem nginxinc/nginx-unprivileged:1.27-alpine foi substituída após evidência técnica.
4. A imagem nginxinc/nginx-unprivileged:1.29-alpine foi escolhida por retornar zero vulnerabilidades HIGH/CRITICAL no Trivy.
5. O manifesto foi atualizado.
6. O rollout no K3s foi validado.
7. O acesso HTTP continuou funcional.
8. O Container Scan foi automatizado em workflow próprio.

Com isso, o laboratório passa a ter validação fragmentada por responsabilidade:

- IaC Scan para manifests Kubernetes.
- Container Scan para imagem executada pelo Deployment.

Essa separação mantém a esteira mais limpa, rastreável e alinhada com uma arquitetura DevSecOps profissional.
