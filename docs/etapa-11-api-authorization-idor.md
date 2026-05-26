# Etapa 11 — API Authorization Testing e IDOR Control

## Contexto

Após criar a API Lab e validar testes básicos de API Security, foi iniciada uma etapa focada em autorização e controle de acesso por objeto.

## Objetivo

Simular e validar um cenário de Broken Object Level Authorization, também conhecido como IDOR, onde um usuário comum não deve acessar dados de outro usuário.

## Evolução da API

A API passou a reconhecer dois tokens de laboratório:

- Bearer user-token
- Bearer admin-token

## Regra de autorização

- user-token pode acessar apenas /api/users/1.
- user-token não pode acessar /api/users/2.
- admin-token pode acessar /api/users/1 e /api/users/2.
- token inválido deve retornar 401.
- ausência de token deve retornar 401.
- usuário inexistente deve retornar 404.

## Testes implementados

- /health deve retornar 200.
- /api/public deve retornar 200.
- /api/private sem token deve retornar 401.
- /api/private com token inválido deve retornar 401.
- /api/private com user-token deve retornar 200.
- /api/private com admin-token deve retornar 200.
- /api/users/1 com user-token deve retornar 200.
- /api/users/2 com user-token deve retornar 403.
- /api/users/2 com admin-token deve retornar 200.
- /api/users/999 com admin-token deve retornar 404.

## Leitura DevSecOps

Esta etapa é mais próxima de um cenário real de API Security, pois não valida apenas disponibilidade ou autenticação, mas sim autorização por objeto.

O teste importante é garantir que um usuário autenticado não consiga acessar dados de outro usuário.

## Resultado esperado

O workflow Lab DevSecOps | API Security Tests deve executar os testes e falhar caso a regra de autorização seja quebrada.

## Próxima ação

Executar o workflow no GitHub Actions e registrar a evidência da validação.

## Resultado final da validação

O workflow Lab DevSecOps | API Security Tests foi executado com sucesso no GitHub Actions usando self-hosted runner.

Resultado:

- API Lab acessível pelo runner.
- Validação de disponibilidade concluída.
- Testes de autenticação executados com sucesso.
- Testes de autorização por perfil executados com sucesso.
- user-token acessou /api/users/1 com sucesso.
- user-token foi bloqueado ao tentar acessar /api/users/2.
- admin-token acessou /api/users/2 com sucesso.
- usuário inexistente retornou 404.
- Workflow finalizado com status Success.

## Conclusão final

A Etapa 11 consolidou o primeiro teste real de autorização da API Lab.

A esteira agora valida não apenas se a API está disponível ou autenticando corretamente, mas também se um usuário autenticado está impedido de acessar objetos que não pertencem a ele.

Essa validação representa uma base prática para detectar falhas de Broken Object Level Authorization, também conhecidas como IDOR.

## Observação

O warning sobre Node.js 20 no GitHub Actions não impactou a execução do workflow. Ele deve ser monitorado futuramente para atualização das actions utilizadas.
