# Etapa 14 — Consolidação do README e Roadmap do Laboratório

## Contexto

Após concluir as etapas de IaC Scan, Container Scan, DAST Baseline, HTTP Hardening, API Security, IDOR Testing e Infra/Runtime Security, foi necessário consolidar a documentação principal do laboratório.

## Objetivo

Transformar o README em uma visão executiva e técnica do laboratório, permitindo entender rapidamente:

- objetivo do projeto;
- arquitetura do lab;
- serviços publicados;
- workflows existentes;
- responsabilidades de cada camada;
- fluxo mental da esteira;
- roadmap de evolução.

## Decisão técnica

O README principal passou a representar a visão geral do laboratório, enquanto os arquivos dentro de docs/ mantêm o detalhamento histórico e técnico de cada etapa.

## Workflows documentados

- iac-scan-trivy.yml
- container-scan-trivy.yml
- dast-baseline-zap.yml
- api-security-tests.yml
- infra-runtime-security.yml

## Camadas documentadas

- IaC Scan
- Container Scan
- DAST Baseline
- HTTP Hardening
- API Security Testing
- Authorization / IDOR Testing
- Infra/Runtime Security

## Diretriz consolidada

A esteira segue o modelo de fragmentação por responsabilidade, evitando concentrar todas as validações em um único workflow.

## Resultado

Com a Etapa 14, o repositório passou a ter uma documentação de entrada mais profissional, facilitando revisão, apresentação, manutenção e evolução futura.

## Próxima ação

Definir a próxima frente de evolução técnica do laboratório.
