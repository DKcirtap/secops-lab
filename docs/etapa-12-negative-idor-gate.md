# Etapa 12 — Teste Negativo Controlado de IDOR

## Contexto

Após implementar testes de API Security para autenticação e autorização por objeto, foi executado um teste negativo controlado para comprovar que a esteira detecta regressão de segurança.

## Objetivo

Simular uma falha de Broken Object Level Authorization, também conhecida como IDOR, e validar que o workflow de API Security falha quando a API permite acesso indevido.

## Estratégia

A vulnerabilidade não foi commitada no repositório.

Foi criada uma cópia temporária da API em /tmp, removendo propositalmente a checagem de autorização por objeto no endpoint /api/users/{user_id}.

## Cenário seguro esperado

- user-token acessa /api/users/1: 200
- user-token acessa /api/users/2: 403
- admin-token acessa /api/users/2: 200

## Cenário vulnerável simulado

A imagem temporária api-lab:0.2.1-idor-vuln removeu a regra que bloqueava user-token ao acessar /api/users/2.

Com isso, user-token passou a acessar /api/users/2 indevidamente, retornando 200.

## Evidência da falha

Teste manual:

- Requisição: GET /api/users/2
- Token: Bearer user-token
- Resultado vulnerável: HTTP 200 OK
- Resultado esperado seguro: HTTP 403 Forbidden

Resultado do script:

O script scripts/api-security-tests.sh falhou corretamente ao detectar que /api/users/2 com user-token retornou 200 em vez de 403.

## Resultado no GitHub Actions

O workflow Lab DevSecOps | API Security Tests foi executado contra a versão vulnerável e falhou corretamente.

Isso comprovou que a esteira detecta regressão de autorização.

## Correção

Após a evidência da falha, o Deployment foi restaurado para a versão segura declarada no manifesto 03-api-lab-deploy.yaml.

A validação foi reexecutada e o comportamento esperado voltou a ser:

- user-token acessando /api/users/2: 403 Forbidden

## Conclusão

A Etapa 12 comprovou o ciclo completo:

1. Regra segura implementada.
2. Teste automatizado criado.
3. Falha de autorização simulada.
4. Workflow falhou corretamente.
5. Versão segura restaurada.
6. Workflow voltou a passar.

Esse ciclo demonstra maturidade DevSecOps, pois valida que a esteira detecta regressões reais de segurança.
