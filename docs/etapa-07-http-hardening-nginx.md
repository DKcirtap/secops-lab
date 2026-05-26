# Etapa 07 — Hardening HTTP no Nginx

## Contexto

Após a execução do DAST Baseline com OWASP ZAP, foram identificados achados relacionados à ausência de headers de segurança HTTP na aplicação Nginx publicada no laboratório K3s.

## Objetivo

Aplicar hardening HTTP no Nginx para reduzir achados do ZAP Baseline e melhorar a postura de segurança da aplicação publicada.

## Estratégia

Foi criado um ConfigMap Kubernetes com uma configuração customizada do Nginx contendo headers de segurança.

A configuração foi montada no container por volume, sem necessidade de criar uma nova imagem Docker neste momento.

## Arquivos criados ou alterados

- 02-nginx-security-config.yaml
- 01-nginx-lab.yaml

## Headers adicionados

- Content-Security-Policy
- X-Frame-Options
- X-Content-Type-Options
- Referrer-Policy
- Permissions-Policy
- Cross-Origin-Opener-Policy
- Cross-Origin-Resource-Policy
- Cross-Origin-Embedder-Policy
- X-Permitted-Cross-Domain-Policies

## Decisão sobre HSTS

O header Strict-Transport-Security não foi aplicado nesta etapa, pois o laboratório está publicado via HTTP em NodePort. HSTS deve ser usado apenas quando houver HTTPS corretamente configurado.

## Validação operacional esperada

- ConfigMap aplicado com sucesso.
- Deployment atualizado com mount do ConfigMap.
- Rollout concluído.
- Pod em estado Running.
- Aplicação respondendo HTTP 200 OK.
- Headers de segurança visíveis via curl -I.
- ZAP Baseline reexecutado para comparação antes/depois.

## Aprendizado

Esta etapa demonstra que DAST não corrige a aplicação automaticamente. Ele evidencia problemas de comportamento HTTP, que precisam ser tratados na configuração da aplicação, proxy ou ingress.

O ciclo aplicado foi:

1. ZAP Baseline encontrou headers ausentes.
2. Achados foram analisados.
3. Configuração Nginx foi endurecida.
4. A aplicação foi revalidada operacionalmente.
5. O DAST será reexecutado para comparar o resultado.
