# Projeto DevOps

## Identificação acadêmica

- Instituição: Faculdade Nova Roma
- Curso: Análise e Desenvolvimento de Sistemas
- Disciplina: Configuração e Manutenção de Infraestrutura de Software – DevOps

## Integrantes da equipe

- Mirela Santos
- kellison carneiro

## Objetivo do projeto
Criar e executar uma aplicação web containerizada utilizando Docker e Docker Compose.

## Serviços utilizados
- Aplicação Web com Nginx
- MySQL
- phpMyAdmin

## Portas
- Aplicação: 8080
- phpMyAdmin: 8081

## Subir o ambiente
docker compose up -d --build

## Remover o ambiente
docker compose down


## Integração Contínua (CI)

O projeto utiliza GitHub Actions para executar:
- Testes automatizados com Python.
- Construção da imagem Docker.
- Teste de funcionamento HTTP (Smoke Test).
- Validação de Pull Requests.

## Versionamento

Foram desenvolvidas e testadas duas versões:
- 1.0.0: versão inicial.
- 2.0.0: versão atualizada.

## Docker Hub

Imagens publicadas:
- mirelasantos/projeto-devops:1.0.0
- mirelasantos/projeto-devops:2.0.0

As imagens possuem digest e identificação do commit
Git por meio da label OCI revision.

## Testes automatizados

Executar os testes:

python3 -m unittest discover -s tests -v

Testar a imagem Docker:

./scripts/testar_imagem.sh mirelasantos/projeto-devops:2.0.0

## Ambientes de implantação

Homologação (HML):
- Porta: 8100
- Configuração: deploy/hml/compose.yaml

Produção (PROD):
- Porta: 8101
- Configuração: deploy/prod/compose.yaml

Os ambientes possuem redes independentes e healthcheck.

## Promoção para produção

A versão 2.0.0 foi inicialmente implantada e validada
em homologação, mantendo a produção na versão 1.0.0.

Após a validação, a versão 2.0.0 foi promovida
para produção.

## Rollback

Foi realizado um rollback manual em produção,
retornando da versão 2.0.0 para a versão 1.0.0,
sem afetar o ambiente de homologação.

## Resultados obtidos

- Testes automatizados aprovados.
- Pipeline de integração contínua aprovado.
- Pull Request integrado à branch main.
- Imagens Docker publicadas.
- Rastreabilidade entre imagem e commit.
- Homologação e produção independentes.
- Promoção de versão validada.
- Rollback manual validado.

## Estado final dos ambientes

- HML: versão 2.0.0.
- PROD: versão 1.0.0 após rollback.

## Deploy por digest e rollback automatico

O script scripts/deploy.sh realiza a implantacao por
digest SHA256, healthcheck e validacao da versao.

A mesma imagem foi promovida de HML para PROD,
sem necessidade de reconstruir a imagem.

Foi simulada uma falha de validacao em HML.
A candidata foi rejeitada e o rollback automatico
restaurou a versao 2.0.0.

A producao permaneceu na versao 1.0.0.
