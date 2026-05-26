# Etapa 13 — Infra/Runtime Security Inventory

## Contexto

Após validar IaC Scan, Container Scan, DAST Baseline, API Security Tests e teste negativo de IDOR, foi iniciada a etapa de inventário runtime do laboratório K3s.

## Objetivo

Validar o estado real do ambiente em execução, identificando pods, services, deployments, endpoints, imagens ativas, NodePorts e portas expostas no host.

## Escopo

Namespace analisado:

- lab-devsecops

Serviços esperados:

- nginx-lab
- api-lab

NodePorts esperados:

- 30090 para nginx-lab
- 30091 para api-lab

## Resultado da coleta manual

O cluster K3s está em estado Ready.

Workloads ativos no namespace lab-devsecops:

- nginx-lab: Running
- api-lab: Running

Services publicados:

- nginx-lab-svc: NodePort 30090
- api-lab-svc: NodePort 30091

Imagens ativas:

- nginxinc/nginx-unprivileged:1.29-alpine
- api-lab:0.2.0

## Validações HTTP

O Nginx respondeu HTTP 200 e apresentou headers de segurança.

A API Lab respondeu corretamente no endpoint /health usando método GET.

Observação:

O uso de curl -I contra /health retornou HTTP 405 porque o método HEAD não está habilitado no endpoint FastAPI. Isso não indica indisponibilidade da API.

## Pontos de atenção runtime

Durante a coleta de portas no host, foram observadas portas sensíveis expostas em 0.0.0.0:

- 5432
- 5672
- 15672

Essas portas não pertencem diretamente ao lab-devsecops-k3s, mas devem ser analisadas em contexto antes de qualquer ação corretiva.

## Diagnóstico DevSecOps

Esta etapa demonstra que segurança não se limita ao repositório ou à imagem.

Mesmo com IaC, Container Scan, DAST e API Security aprovados, ainda é necessário observar o runtime real:

- O que está rodando?
- Quais portas estão expostas?
- Quais imagens estão ativas?
- Quais services existem?
- O estado do cluster corresponde ao esperado?

## Próxima ação

Automatizar a coleta de inventário runtime em um workflow manual usando self-hosted runner.

## Resultado final da automação

O workflow Lab DevSecOps | Infra Runtime Security foi executado com sucesso no GitHub Actions usando self-hosted runner.

Resultado:

- Inventário de nodes coletado.
- Inventário de pods coletado.
- Inventário de services coletado.
- Inventário de EndpointSlices coletado.
- Inventário de deployments coletado.
- Inventário de imagens em execução coletado.
- Inventário de portas do host coletado.
- Validação HTTP do Nginx LAB retornou 200.
- Validação HTTP da API LAB /health retornou 200.
- Artifact infra-runtime-reports gerado com sucesso.

## Evidências geradas

O artifact infra-runtime-reports contém relatórios separados para:

- nodes
- resources
- pods
- services
- endpointslices
- deployments
- images
- host ports
- nginx response
- api health response

## Pontos de atenção observados

Foram identificadas portas sensíveis escutando em 0.0.0.0 no host, incluindo:

- 5432
- 5672
- 15672

Essas portas devem ser analisadas em contexto antes de qualquer ação corretiva, pois podem pertencer a serviços externos ao laboratório DevSecOps.

## Conclusão final

A Etapa 13 consolidou a camada de Infra/Runtime Security do laboratório.

Com essa etapa, o lab passou a validar não apenas arquivos, imagens e comportamento HTTP/API, mas também o estado real do ambiente em execução.

