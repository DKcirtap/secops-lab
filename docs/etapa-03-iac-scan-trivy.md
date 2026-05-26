# Etapa 03 — IaC Scan com Trivy Config

## Contexto

Após a criação do laboratório K3s e versionamento dos manifests Kubernetes no GitHub, foi criada a primeira automação DevSecOps do repositório: um workflow de IaC Scan usando Trivy Config.

O objetivo desta etapa foi validar os manifests Kubernetes antes de evoluir o laboratório para aplicações mais complexas.

## Ambiente

- Cluster: K3s single-node
- Namespace: lab-devsecops
- Aplicação inicial: Nginx
- Exposição: NodePort 30090
- Repositório: lab-devsecops-k3s
- Workflow: Lab DevSecOps | IaC Scan | Trivy

## Arquivos analisados

- 00-namespace.yaml
- 01-nginx-lab.yaml

## Resultado inicial do scan

O workflow executou corretamente, mas o gate de segurança falhou porque o Trivy encontrou achados HIGH no manifesto 01-nginx-lab.yaml.

Resumo do Trivy:

- 00-namespace.yaml: 0 misconfigurations
- 01-nginx-lab.yaml: 3 misconfigurations
- Severidade: HIGH
- Critical: 0

## Achados encontrados

### KSV-0014 — HIGH

Descrição:

O container nginx do Deployment nginx-lab não define securityContext.readOnlyRootFilesystem como true.

Leitura técnica:

O filesystem raiz gravável permite que uma aplicação ou processo comprometido escreva arquivos no container. Um filesystem imutável reduz a possibilidade de adulteração local e escrita de executáveis maliciosos.

### KSV-0118 — HIGH

Descrição:

O container nginx está usando securityContext padrão.

Leitura técnica:

Ao depender do securityContext padrão, o container pode herdar permissões mais amplas do que o necessário. Isso aumenta o risco em caso de exploração da aplicação ou do runtime.

### KSV-0118 — HIGH

Descrição:

O Deployment nginx-lab está usando securityContext padrão no Pod, permitindo privilégios root.

Leitura técnica:

O Pod não define parâmetros mínimos de segurança, como runAsNonRoot e seccompProfile. Isso reduz o controle sobre como o container é executado no cluster.

## Diagnóstico DevSecOps

O manifesto inicial foi suficiente para validar o funcionamento do K3s, do Deployment, do Service e do NodePort. Porém, ele ainda não estava endurecido para um padrão DevSecOps.

A falha do workflow foi esperada e positiva para o estudo, pois comprovou que:

- o workflow foi acionado corretamente;
- o Trivy analisou os manifests;
- o relatório foi gerado;
- o artifact foi publicado;
- o gate bloqueou achados HIGH/CRITICAL conforme a política definida.

## Decisão técnica

A correção será feita por hardening do manifesto Kubernetes.

A estratégia recomendada é:

- substituir a imagem nginx padrão por uma imagem unprivileged;
- ajustar a porta interna do container para 8080;
- definir securityContext no Pod;
- definir securityContext no container;
- impedir privilege escalation;
- ativar readOnlyRootFilesystem;
- remover Linux capabilities;
- montar /tmp com emptyDir para compatibilidade operacional.

## Próxima ação

Aplicar hardening no arquivo 01-nginx-lab.yaml, validar localmente no K3s, rodar Trivy localmente e depois realizar commit/push para reexecutar o GitHub Actions.

## Aprendizado

Este exercício demonstrou o ciclo prático de DevSecOps aplicado a Kubernetes:

1. Criar manifesto funcional.
2. Versionar infraestrutura como código.
3. Automatizar IaC Scan.
4. Detectar misconfiguration.
5. Interpretar o risco.
6. Corrigir o manifesto.
7. Reexecutar o gate.
8. Manter evidência técnica documentada.

## Resultado após correção

Após a análise dos achados HIGH do Trivy, o manifesto 01-nginx-lab.yaml foi endurecido com securityContext no Pod e no container.

Correções aplicadas:

- Substituição da imagem nginx padrão por nginxinc/nginx-unprivileged:1.27-alpine.
- Ajuste da porta interna do container de 80 para 8080.
- Ajuste do targetPort do Service para 8080.
- Definição de runAsNonRoot no Pod.
- Definição de seccompProfile como RuntimeDefault.
- Bloqueio de privilege escalation.
- Ativação de readOnlyRootFilesystem.
- Execução com usuário e grupo não-root.
- Remoção de Linux capabilities com drop ALL.
- Montagem de /tmp via emptyDir para compatibilidade operacional.

Validação operacional executada:

- kubectl apply concluído com sucesso.
- Rollout do deployment nginx-lab concluído.
- Pod novo em estado Running.
- Service NodePort mantido na porta 30090.
- curl local retornando HTTP 200 OK.
- curl via IP do node retornando HTTP 200 OK.

Conclusão:

O hardening foi aplicado sem quebrar a funcionalidade da aplicação. O próximo passo é validar novamente com Trivy Config e reexecutar o GitHub Actions para confirmar o gate verde.

## Resultado final da esteira

Após o hardening do manifesto Kubernetes, o workflow Lab DevSecOps | IaC Scan | Trivy foi executado novamente no GitHub Actions.

Resultado final:

- Job IaC Scan | Kubernetes Manifests executado com sucesso.
- Trivy Config Scan executado sem achados HIGH/CRITICAL bloqueantes.
- Artifact trivy-iac-report gerado com sucesso.
- Gate Fail on HIGH/CRITICAL IaC findings foi ignorado corretamente, pois não havia achados bloqueantes.
- Step IaC Scan approved executado com sucesso.
- Workflow finalizado com status Success.

## Conclusão final

A etapa comprovou o ciclo completo de DevSecOps aplicado a Infrastructure as Code:

1. Manifesto Kubernetes funcional criado.
2. Workflow de IaC Scan implementado.
3. Trivy detectou misconfigurations HIGH.
4. Gate bloqueou corretamente a esteira.
5. Achados foram documentados.
6. Manifesto foi corrigido com hardening.
7. Aplicação continuou funcional após o hardening.
8. Workflow foi reexecutado e aprovado.

Com isso, o laboratório passa a ter um primeiro gate real de segurança para manifests Kubernetes, validando infraestrutura como código antes da evolução para etapas futuras como Container Scan, DAST Baseline, API Security e Runtime/K8s Security.
