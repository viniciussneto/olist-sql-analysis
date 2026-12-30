# Análise de Dados em SQL — Dataset Olist (PostgreSQL)

Projeto de portfólio focado em exploração de dados, cruzamentos (`JOIN`s) e agregações utilizando o dataset público de e-commerce da Olist no **PostgreSQL**, com apoio do **DBeaver**.

## Objetivo
Responder perguntas de negócio a partir dos dados de itens de pedido, produtos e pagamentos, aplicando boas práticas de SQL e tratando cuidados comuns de cardinalidade (relações 1:N).

## Ambiente e Ferramentas
* **SGBD:** PostgreSQL (esquema `public`)
* **Cliente SQL:** DBeaver
* **Fonte dos dados:** Dataset público *Brazilian E-Commerce Public Dataset by Olist* (os arquivos CSV originais não estão versionados neste repositório).

## Estrutura do Projeto
```text
olist-sql-analysis/
├── README.md
├── .gitignore
└── sql/
    ├── 01_schema_checks.sql      # Checagem de colunas, contagem de linhas e chaves distintas
    ├── 02_joins_base.sql         # Cruzamentos principais (itens, produtos e pagamentos)
    └── 03_business_queries.sql   # Agregações e métricas por categoria de produto