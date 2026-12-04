# Relatório - Prática Integradora Final de DevOps

## Identificação

Faculdade Nova Roma
Curso: Análise e Desenvolvimento de Sistemas
Professor: Adilson da Silva
Integrantes: Mirela Santos e Kellison Carneiro

## Objetivo

Demonstrar o ciclo de desenvolvimento, integração contínua,
publicação, implantação, monitoramento e recuperação de uma
aplicação web containerizada.

## Arquitetura

- Máquina virtual Ubuntu no VirtualBox.
- Aplicação web utilizando Nginx.
- Banco de dados MySQL.
- Administração pelo phpMyAdmin.
- Git e GitHub para versionamento.
- GitHub Actions para integração contínua.
- Docker Hub para publicação de imagens.
- Docker Compose para gerenciamento dos ambientes.
- Prometheus e Grafana para monitoramento.

## Evidências

### E1 - Git, CI e testes

Versionamento do código, testes automatizados com Python,
build da imagem Docker e smoke test HTTP.

### E2 - Registry e versionamento

Publicação das versões 1.0.0 e 2.0.0 no Docker Hub,
com identificação por tag, digest e commit Git.

### E3 - Entrega contínua

Implantação por digest, validação em homologação,
promoção para produção e rollback.

### E4 - Persistência e recuperação

Utilização de volume persistente, variáveis e secrets.
Recriação do container MySQL sem perda de registros.
Exportação e importação do backup pelo phpMyAdmin.
Os registros original e recuperado foram comparados
e apresentaram conteúdo idêntico.

### E5 - Monitoramento e diagnóstico

Monitoramento com Prometheus e Grafana.
Painel de memória residente do Prometheus.
Verificação de recursos da aplicação com Docker Stats.
Diagnóstico HTTP 200 e HTTP 404.
Os logs identificaram uma rota inexistente.
O container permaneceu em execução.

### E6 - Incidente e recuperação

A imagem defeituosa 9.9.9 foi implantada em HML.
O healthcheck foi aprovado, mas a validação do
conteúdo rejeitou a candidata.

O rollback automático restaurou a versão 2.0.0.
A produção permaneceu na versão 1.0.0.

## Questões de reflexão

### 1. Por que Git, tag e digest não são equivalentes?

O Git controla o histórico do código-fonte.
A tag Docker identifica uma versão da imagem, mas pode
ser alterada para apontar para outra imagem.
O digest identifica o conteúdo exato do artefato,
garantindo maior rastreabilidade e reprodutibilidade.

### 2. O que diferencia CI, Continuous Delivery e Continuous Deployment?

CI automatiza a integração, construção e testes do código.
Continuous Delivery mantém o software preparado para
implantação, permitindo aprovação manual.
Continuous Deployment automatiza também a implantação
em produção após a aprovação das verificações.

### 3. Que evidência separa um problema de infraestrutura de um erro de aplicação?

O estado dos containers, healthchecks, métricas,
logs e respostas HTTP auxiliam no diagnóstico.
No projeto, a resposta HTTP 200 confirmou disponibilidade,
enquanto o HTTP 404 e os logs identificaram uma rota
inexistente, sem indisponibilidade do container.

### 4. Por que dados persistidos exigem backup e recuperação próprios?

Volumes preservam os dados após a recriação dos containers,
mas não protegem contra exclusão, corrupção ou perda do disco.
O backup permite recuperar os registros independentemente
do ciclo de vida da aplicação.

### 5. Qual a diferença entre variável, secret e volume?
Como proteger credenciais?

Variáveis configuram o comportamento dos serviços.
Secrets fornecem informações confidenciais.
Volumes armazenam dados persistentes.

As credenciais devem permanecer fora do repositório,
com permissões restritas e arquivos protegidos pelo gitignore.

## Conclusão

O projeto demonstrou práticas de integração contínua,
entrega contínua, versionamento, persistência,
monitoramento e recuperação de falhas.

Estado final:
- HML: versão 2.0.0.
- PROD: versão 1.0.0.
- Dados originais e restaurados preservados.

## Versões das ferramentas e arquitetura
```
Ubuntu 24.04.5 LTS
amd64
git version 2.43.0
Python 3.12.3
Docker version 29.8.2, build 7fc2dff
Docker Compose version v5.6.0
github.com/docker/buildx v0.37.1 0b265a9f62db554fa9aba6dd19e1bd5704bc7d8a
               total       usada       livre    compart.  buff/cache  disponível
Mem.:          7,8Gi       4,7Gi       537Mi        84Mi       2,0Gi       3,1Gi
Swap:          4,0Gi       3,1Gi       877Mi
4
```
