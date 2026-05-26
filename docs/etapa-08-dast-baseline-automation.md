# Etapa 08 — Automação DAST Baseline com OWASP ZAP

## Contexto

Após executar o OWASP ZAP Baseline manualmente contra a aplicação publicada no laboratório K3s, foi criada uma automação dedicada para DAST Baseline usando GitHub Actions e self-hosted runner.

## Objetivo

Automatizar a execução do DAST Baseline em um workflow separado, mantendo a diretriz de fragmentação por responsabilidade.

## Decisão técnica

Como o alvo do laboratório está publicado em rede interna, foi configurado um self-hosted runner na própria VM do laboratório.

Essa decisão permite que o GitHub Actions execute o OWASP ZAP com acesso ao alvo interno exposto via NodePort.

## Runner utilizado

Runner self-hosted configurado com labels:

- self-hosted
- lab-devsecops
- k3s
- dast

## Workflow criado

Arquivo:

.github/workflows/dast-baseline-zap.yml

Nome:

Lab DevSecOps | DAST Baseline | OWASP ZAP

## Estratégia de execução

O workflow foi configurado com workflow_dispatch, permitindo execução manual e controlada.

Nesta fase do laboratório, o DAST opera como evidência/warning, não como bloqueio definitivo.

## Validações executadas

- Checkout do repositório.
- Exibição do alvo.
- Validação de disponibilidade do alvo com curl.
- Execução do OWASP ZAP Baseline via Docker.
- Geração de relatórios HTML, JSON e Markdown.
- Upload dos relatórios como artifact.
- Execução da política de warning.
- Workflow finalizado com sucesso.

## Resultado

O workflow DAST Baseline foi executado com sucesso no self-hosted runner.

## Aprendizado

Esta etapa consolidou a diferença entre scans estáticos e dinâmicos:

- IaC Scan valida arquivos Kubernetes.
- Container Scan valida a imagem executada.
- DAST valida o comportamento HTTP da aplicação publicada.

Também reforçou que DAST depende de alvo disponível, rede acessível e escopo controlado.

## Próxima ação

Evoluir o laboratório para incluir uma API simples, permitindo iniciar testes de API Security.
