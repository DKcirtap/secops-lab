# Etapa 15 — SCA Python Dependencies

## Contexto

Durante a criação da API Lab, o Container Scan identificou uma vulnerabilidade HIGH na dependência Python Starlette, mesmo com manifesto Kubernetes, Dockerfile e imagem base sem achados relevantes.

Isso demonstrou a necessidade de separar uma camada dedicada para SCA de dependências da aplicação.

## Objetivo

Criar uma validação dedicada para dependências Python da API Lab, analisando diretamente o arquivo api-lab/requirements.txt.

## Ferramenta utilizada

- pip-audit

## Arquivos criados

- scripts/sca-python-dependencies.sh
- .github/workflows/sca-python-dependencies.yml

## Estratégia

O script executa pip-audit contra o arquivo de requirements da API Lab e gera um relatório JSON em sca-reports/.

O workflow executa o script, publica o relatório como artifact e falha caso sejam encontradas vulnerabilidades conhecidas.

## Responsabilidade da camada

SCA responde à pergunta:

“As dependências Python declaradas pela aplicação possuem vulnerabilidades conhecidas?”

## Diferença para Container Scan

Container Scan valida a imagem completa, incluindo sistema operacional, pacotes e dependências instaladas.

SCA valida diretamente as dependências da aplicação, antes mesmo de depender do build da imagem.

## Política inicial

Nesta etapa, o workflow falha caso o pip-audit retorne vulnerabilidades conhecidas.

## Resultado esperado

Com as dependências corrigidas da API Lab, o workflow deve finalizar com status Success e gerar artifact pip-audit-report.

## Próxima ação

Executar o workflow no GitHub Actions e registrar a evidência final da validação.

## Resultado final da validação

O workflow Lab DevSecOps | SCA Python Dependencies foi executado com sucesso no GitHub Actions.

Resultado:

- Checkout do repositório concluído.
- Ambiente Python configurado.
- Script de SCA executado com pip-audit.
- Relatório gerado em sca-reports/.
- Artifact pip-audit-report publicado.
- Nenhuma vulnerabilidade bloqueante identificada nas dependências Python atuais.
- Workflow finalizado com status Success.

## Conclusão final

A Etapa 15 consolidou uma camada dedicada de SCA para dependências Python.

Com isso, o laboratório passa a validar vulnerabilidades conhecidas diretamente no arquivo api-lab/requirements.txt, sem depender exclusivamente do Container Scan.

Essa separação melhora a rastreabilidade e reforça a fragmentação por responsabilidade:

- Container Scan valida imagem.
- SCA valida dependências declaradas da aplicação.

