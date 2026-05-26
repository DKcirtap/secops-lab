# Etapa 06 — DAST Baseline com OWASP ZAP

## Contexto

Após validar as camadas de IaC Scan e Container Scan, foi executado o primeiro DAST Baseline contra a aplicação Nginx publicada no laboratório K3s.

## Objetivo

Validar o comportamento HTTP da aplicação em execução, usando análise dinâmica e passiva com OWASP ZAP Baseline.

## Estratégia

Foi utilizado o ZAP Baseline via Docker, sem active scan, contra o endpoint HTTP do laboratório.

## Resultado do scan

Resumo dos alertas:

- High: 0
- Medium: 2
- Low: 7
- Informational: 1

## Achados Medium

### Content Security Policy Header Not Set

O ZAP identificou ausência do header Content-Security-Policy.

Leitura técnica:

A ausência de CSP reduz a capacidade de mitigação contra XSS, injeção de conteúdo e carregamento indevido de recursos externos.

### Missing Anti-clickjacking Header

O ZAP identificou ausência de proteção contra clickjacking.

Leitura técnica:

A aplicação não define X-Frame-Options nem frame-ancestors via CSP, permitindo que a página seja embutida em frames por terceiros.

## Achados Low

Foram identificadas ausências de headers adicionais de segurança:

- Cross-Origin-Embedder-Policy
- Cross-Origin-Opener-Policy
- Cross-Origin-Resource-Policy
- Permissions-Policy
- X-Content-Type-Options
- Redução de vazamento de versão no header Server
- Banner/version leak em respostas auxiliares

## Diagnóstico DevSecOps

O DAST Baseline demonstrou que a aplicação está funcional, sem achados High, mas ainda sem hardening HTTP adequado.

Isso confirma que a camada DAST avalia um aspecto diferente das etapas anteriores:

- IaC Scan validou o manifesto Kubernetes.
- Container Scan validou a imagem do container.
- DAST Baseline validou respostas HTTP reais da aplicação publicada.

## Decisão técnica

A próxima etapa será aplicar hardening HTTP no Nginx, adicionando headers de segurança e reduzindo vazamento de informações.

## Próxima ação

Criar configuração customizada de Nginx com headers de segurança, atualizar a imagem/manifests do laboratório, validar o acesso HTTP e reexecutar o ZAP Baseline.
