# SecOps Lab — DevSecOps com k3s

Laboratório prático de DevSecOps com foco em Kubernetes k3s, CI/CD seguro, análise de vulnerabilidades, hardening de workloads e testes automatizados de segurança.

Este projeto foi construído como ambiente pessoal de estudo e demonstração técnica, sem exposição de dados corporativos, credenciais reais, endpoints internos ou informações sensíveis.

## Objetivo

Demonstrar, de forma prática, uma esteira DevSecOps aplicada a um ambiente Kubernetes leve utilizando k3s.

O laboratório cobre:

- Deploy de workloads em Kubernetes k3s
- Publicação e consumo de imagens Docker
- Hardening básico de Nginx
- Análise IaC com Trivy
- Análise de imagem de container
- DAST com OWASP ZAP
- Testes de segurança em API
- Validação de falhas de autorização/IDOR
- Inventário básico de segurança em runtime
- Organização de documentação técnica por etapas

## Visão geral da arquitetura

O ambiente é composto por dois workloads principais:

| Aplicação   | Função                                        | Imagem                                    |
| ----------- | --------------------------------------------- | ----------------------------------------- |
| `nginx-lab` | Serviço web com hardening HTTP básico         | `nginxinc/nginx-unprivileged:1.29-alpine` |
| `api-lab`   | API Flask controlada para testes de segurança | `api-lab:0.2.0`                           |

Porta utilizada no laboratório:

```text
30091
```

## Stack utilizada

- Kubernetes k3s
- Docker
- GitHub Actions
- GitHub Container Registry
- Trivy
- OWASP ZAP
- Gitleaks
- Nginx unprivileged
- Python Flask
- Shell Script
- YAML/Kubernetes manifests

## Estrutura do projeto

```text
.
├── .github/workflows/
│   ├── iac-scan-trivy.yml
│   ├── container-scan-trivy.yml
│   ├── dast-baseline-zap.yml
│   ├── api-security-tests.yml
│   └── infra-runtime-security.yml
├── api-lab/
│   ├── app.py
│   ├── Dockerfile
│   └── requirements.txt
├── docs/
│   ├── etapa-03-iac-scan-trivy.md
│   ├── etapa-05-container-scan-trivy.md
│   ├── etapa-06-dast-baseline-zap.md
│   ├── etapa-07-http-hardening-nginx.md
│   ├── etapa-08-dast-baseline-automation.md
│   ├── etapa-09-api-lab-k3s.md
│   ├── etapa-10-api-security-tests.md
│   ├── etapa-11-api-authorization-idor.md
│   ├── etapa-12-negative-idor-gate.md
│   └── etapa-13-infra-runtime-security.md
├── scripts/
│   ├── api-security-tests.sh
│   └── infra-runtime-inventory.sh
├── 00-namespace.yaml
├── 01-nginx-lab.yaml
├── 02-nginx-security-config.yaml
├── 03-api-lab-deploy.yaml
├── 04-api-lab-service.yaml
└── README.md
```

## Pipelines de segurança

O projeto contém workflows separados por tipo de validação, simulando uma esteira DevSecOps modular.

### IaC Scan com Trivy

Arquivo:

```text
.github/workflows/iac-scan-trivy.yml
```

Objetivo:

- Validar manifests Kubernetes
- Identificar más práticas em arquivos YAML
- Detectar configurações inseguras de infraestrutura como código

### Container Scan com Trivy

Arquivo:

```text
.github/workflows/container-scan-trivy.yml
```

Objetivo:

- Analisar vulnerabilidades na imagem da aplicação
- Validar riscos em dependências e sistema operacional da imagem
- Simular gate de segurança antes da entrega

### DAST Baseline com OWASP ZAP

Arquivo:

```text
.github/workflows/dast-baseline-zap.yml
```

Objetivo:

- Executar análise dinâmica contra aplicação em execução
- Identificar headers ausentes, configurações HTTP inseguras e riscos expostos em runtime
- Automatizar validações básicas de segurança web

### API Security Tests

Arquivo:

```text
.github/workflows/api-security-tests.yml
```

Objetivo:

- Validar endpoints públicos e privados
- Testar comportamento de autenticação/autorização
- Simular cenários de falha como IDOR
- Garantir que endpoints sensíveis não aceitem acessos indevidos

### Infra Runtime Security

Arquivo:

```text
.github/workflows/infra-runtime-security.yml
```

Objetivo:

- Coletar inventário básico do ambiente
- Validar recursos em execução
- Apoiar inspeções de segurança operacional no cluster

## Documentação por etapas

A pasta `docs/` contém a evolução técnica do laboratório, separada por etapas.

| Etapa | Tema                                   |
| ----- | -------------------------------------- |
| 03    | IaC Scan com Trivy                     |
| 05    | Container Scan com Trivy               |
| 06    | DAST Baseline com OWASP ZAP            |
| 07    | Hardening HTTP com Nginx               |
| 08    | Automação do DAST Baseline             |
| 09    | Deploy da API Lab no k3s               |
| 10    | Testes de segurança em API             |
| 11    | Testes de autorização e IDOR           |
| 12    | Negative IDOR Gate                     |
| 13    | Segurança de infraestrutura em runtime |

## Manifests Kubernetes

| Arquivo                         | Função                              |
| ------------------------------- | ----------------------------------- |
| `00-namespace.yaml`             | Criação do namespace do laboratório |
| `01-nginx-lab.yaml`             | Deploy do Nginx Lab                 |
| `02-nginx-security-config.yaml` | Configurações de hardening HTTP     |
| `03-api-lab-deploy.yaml`        | Deploy da API Lab                   |
| `04-api-lab-service.yaml`       | Exposição da API via Service        |

## API Lab

A aplicação `api-lab` foi criada para simular endpoints controlados de teste.

Ela permite validar cenários como:

- Endpoint público
- Endpoint privado
- Autorização baseada em token de laboratório
- Tentativa de acesso indevido a recurso de outro usuário
- Testes negativos para falhas de autorização

## Scripts auxiliares

```text
scripts/
├── api-security-tests.sh
└── infra-runtime-inventory.sh
```

### `api-security-tests.sh`

Executa validações contra a API Lab, testando comportamento esperado de endpoints públicos, privados e cenários de autorização.

### `infra-runtime-inventory.sh`

Coleta informações básicas do ambiente em execução para apoio em inspeções de segurança e documentação operacional.

## Como executar

### Aplicar os manifests no k3s

```bash
kubectl apply -f 00-namespace.yaml
kubectl apply -f 01-nginx-lab.yaml
kubectl apply -f 02-nginx-security-config.yaml
kubectl apply -f 03-api-lab-deploy.yaml
kubectl apply -f 04-api-lab-service.yaml
```

### Validar recursos

```bash
kubectl get pods -A
kubectl get svc -A
kubectl get deploy -A
```

### Testar API Lab

```bash
curl -s http://127.0.0.1:30091/health
curl -s http://127.0.0.1:30091/api/public
curl -i http://127.0.0.1:30091/api/private
```

### Executar testes de segurança da API

```bash
chmod +x scripts/api-security-tests.sh
./scripts/api-security-tests.sh
```

### Executar inventário de runtime

```bash
chmod +x scripts/infra-runtime-inventory.sh
./scripts/infra-runtime-inventory.sh
```

## Boas práticas aplicadas

- Separação de etapas de segurança por workflow
- Uso de imagens unprivileged
- Análise de infraestrutura como código
- Análise de vulnerabilidades em containers
- Testes automatizados de API
- Validação de autorização
- Documentação técnica incremental
- Simulação de gates de segurança
- Organização de manifests Kubernetes
- Uso de laboratório isolado sem dados sensíveis

## Sanitização e segurança

Este repositório foi preparado para apresentação técnica e não contém:

- Dados corporativos
- Credenciais reais
- Tokens reais
- Kubeconfig real
- Certificados privados
- Endpoints internos
- Informações sensíveis de ambiente produtivo

Os tokens citados no projeto, como `user-token`, `admin-token` e `invalid-token`, são valores fictícios usados exclusivamente para testes controlados de autorização no laboratório.

## Limites do projeto

Este repositório é um laboratório técnico e não representa um ambiente produtivo completo.

Alguns pontos foram mantidos simples de propósito para facilitar estudo, reprodução e validação.

## Status

Projeto em evolução contínua.

Etapas já documentadas:

- IaC Scan
- Container Scan
- DAST Baseline
- Hardening HTTP
- API Security Tests
- Testes de autorização/IDOR
- Runtime Security Inventory

## Autor

Patrick Duarte

Laboratório pessoal voltado a DevOps, DevSecOps, Kubernetes, segurança de aplicações e automação de esteiras técnicas.
