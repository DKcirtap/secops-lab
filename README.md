# Lab DevSecOps K3s

Laboratório prático de DevSecOps com foco em Kubernetes/K3s, GitHub Actions, Trivy, OWASP ZAP, API Security, hardening HTTP e inventário runtime.

Este repositório foi criado para estudar e validar, de forma controlada, uma esteira DevSecOps fragmentada por responsabilidade.

## Objetivo

Construir um laboratório real para praticar:

- Kubernetes/K3s
- Deploy declarativo com manifests YAML
- IaC Scan
- Container Scan
- DAST Baseline
- HTTP Security Headers
- API Security Testing
- Authorization Testing / IDOR
- Infra/Runtime Security
- GitHub Actions com self-hosted runner
- Documentação técnica por etapa

## Ambiente

- Cluster: K3s single-node
- Namespace: lab-devsecops
- Runner: self-hosted GitHub Actions
- Runtime: containerd via K3s
- Exposição: NodePort

## Serviços publicados

| Serviço | Descrição | Porta interna | NodePort |
|---|---|---:|---:|
| nginx-lab | Aplicação web estática com hardening HTTP | 8080 | 30090 |
| api-lab | API FastAPI para testes de API Security | 8000 | 30091 |

## Imagens em uso

| Aplicação | Imagem |
|---|---|
| nginx-lab | nginxinc/nginx-unprivileged:1.29-alpine |
| api-lab | api-lab:0.2.0 |

## Estrutura principal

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
