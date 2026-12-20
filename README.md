
<h1 align="center">FINANCIAL PERFORMANCE ANALYTICS</h1>

<p align="center">
  <strong>Multi-Currency Financial Intelligence Platform</strong>
</p>

<p align="center">
  Financial Analytics · Data Engineering · Business Intelligence
</p>

<p align="center">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/PostgreSQL-19-336791?style=flat-square&logo=postgresql&logoColor=white">
  <img alt="Python" src="https://img.shields.io/badge/Python-3.15-3776AB?style=flat-square&logo=python&logoColor=white">
  <img alt="Power BI" src="https://img.shields.io/badge/Power_BI-F2C811?style=flat-square&logo=powerbi&logoColor=black">
  <img alt="SQL" src="https://img.shields.io/badge/SQL-7C3AED?style=flat-square">
  <img alt="ETL" src="https://img.shields.io/badge/ETL-5B21B6?style=flat-square">
  <img alt="Currency" src="https://img.shields.io/badge/Currency-USD%20%2F%20BRL-059669?style=flat-square">
  <img alt="Status" src="https://img.shields.io/badge/Status-In_Development-64748B?style=flat-square">
</p>

---

## Resumo | Abstract

### Português (BR)

O Financial Performance Analytics é um projeto de Business
Intelligence de ponta a ponta, desenvolvido para apoiar a
análise do desempenho financeiro corporativo por meio de
engenharia de dados, modelagem relacional, automação de
processos e visualização analítica.

A solução prevê a integração de dados financeiros sintéticos
com cotações cambiais históricas provenientes da API PTAX do
Banco Central do Brasil, permitindo análises multimoeda em
dólar americano (USD) e real brasileiro (BRL).

O projeto utiliza PostgreSQL, Python, SQL e Power BI, com foco
em arquitetura de dados, governança, qualidade, rastreabilidade
e apoio à tomada de decisão estratégica.

### English (EN)

Financial Performance Analytics is an end-to-end Business
Intelligence project designed to support corporate financial
performance analysis through data engineering, relational
modeling, process automation and analytical visualization.

The solution is designed to integrate synthetic financial data
with historical exchange rates from the Central Bank of
Brazil's PTAX API, enabling multi-currency reporting in
US dollars (USD) and Brazilian reais (BRL).

The project uses PostgreSQL, Python, SQL and Power BI, with
a focus on data architecture, governance, data quality,
traceability and strategic decision-making.

---

## Contexto de negócio

Organizações que operam em ambientes complexos precisam
consolidar informações financeiras de diferentes fontes,
garantindo consistência, confiabilidade e disponibilidade
dos dados para o acompanhamento do desempenho empresarial.

Este projeto simula um ambiente corporativo de planejamento
financeiro e controladoria (FP&A), permitindo avaliar
resultados financeiros, rentabilidade, desvios orçamentários
e impactos cambiais.

## Objetivos do projeto

- Monitorar o desempenho financeiro corporativo.
- Desenvolver uma DRE gerencial.
- Analisar valores orçados e realizados.
- Identificar desvios financeiros.
- Avaliar custos, despesas e rentabilidade.
- Analisar impactos das variações cambiais.
- Implementar pipelines ETL reproduzíveis.
- Aplicar práticas de governança e qualidade de dados.
- Disponibilizar indicadores para tomada de decisão.

## Arquitetura de dados

A arquitetura proposta é organizada em camadas, separando
ingestão, transformação, armazenamento, análise e auditoria.

```mermaid
flowchart TD
    A[BCB PTAX API] --> C[Python Ingestion]
    B[Synthetic Financial Data] --> C
    C --> D[PostgreSQL Staging]
    D --> E[PostgreSQL Core]
    E --> F[Analytical Data Mart]
    F --> G[Power BI Semantic Model]
    G --> H[Financial Dashboards]
    C -.-> I[Audit Layer]
    E -.-> I
```

### Camadas do PostgreSQL

| Schema | Responsabilidade |
| :--- | :--- |
| staging | Ingestão e armazenamento de dados brutos |
| core | Tratamento, padronização e validação dos dados |
| mart | Modelo dimensional e views analíticas |
| audit | Auditoria, rastreabilidade e controle de qualidade |

## Tecnologias utilizadas

| Tecnologia | Aplicação |
| :--- | :--- |
| PostgreSQL | Banco de dados relacional |
| SQL | Transformação e modelagem de dados |
| Python | Ingestão, automação e validação |
| BCB PTAX API | Histórico de taxas cambiais |
| Requests | Consumo de APIs HTTP |
| Psycopg | Integração Python e PostgreSQL |
| Pandas | Manipulação e tratamento de dados |
| Python Dotenv | Gerenciamento de variáveis de ambiente |
| Pytest | Testes automatizados |
| Power BI | Visualização e inteligência de negócios |
| Power Query | Integração e preparação de dados |
| DAX | Indicadores e cálculos analíticos |
| Git e GitHub | Versionamento e documentação |

## Arquitetura multimoeda

| Propriedade | Definição |
| :--- | :--- |
| Moeda base | USD — Dólar americano |
| Moeda alternativa | BRL — Real brasileiro |
| Fonte cambial | API PTAX do Banco Central do Brasil |
| Frequência da fonte | Diária |
| Conversão gerencial | Taxa média mensal de venda |
| Taxas orçamentárias | Cenários simulados e identificados |
| Idioma dos dashboards | Inglês |

A implementação utilizará taxas cambiais históricas,
preservando a competência dos registros financeiros e
evitando a conversão de todo o histórico por uma única
cotação atual.

## Segurança e controle de acesso

O projeto utiliza usuários específicos para diferentes
responsabilidades, seguindo o princípio do menor privilégio.

| Usuário | Responsabilidade |
| :--- | :--- |
| finance_admin | Administração da estrutura do projeto |
| finance_etl | Ingestão e transformação de dados |
| finance_reader | Consumo dos dados analíticos |

As credenciais são gerenciadas por variáveis de ambiente
e não devem ser armazenadas diretamente no código-fonte
ou publicadas no repositório.

## Dashboards planejados

| Página | Finalidade |
| :--- | :--- |
| Executive Overview | Visão consolidada do desempenho financeiro |
| Income Statement | Demonstração gerencial de resultados |
| Budget vs Actual | Comparação entre orçamento e realizado |
| Cost & Expense Analytics | Análise de custos e despesas |
| Profitability Analytics | Análise de rentabilidade e margens |

## Estrutura do projeto

```text
financial-performance-analytics/
├── assets/
├── data/
├── database/
│   ├── 01_setup/
│   ├── 02_staging/
│   ├── 03_core/
│   ├── 04_etl/
│   ├── 05_mart/
│   ├── 06_views/
│   └── 07_validation/
├── scripts/
├── dashboard/
├── docs/
├── tests/
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

> Estrutura planejada. Diretórios vazios poderão não estar
> disponíveis no repositório durante o desenvolvimento.

## Configuração do ambiente

### Pré-requisitos

- PostgreSQL 19
- Python 3.15
- Git
- DBeaver
- Visual Studio Code
- Power BI Desktop

### Ambiente virtual Python

```powershell
python -m venv .venv
```

### Instalação das dependências

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### Configuração do banco de dados

Executar os scripts da pasta `database/01_setup/`
na seguinte ordem:

1. `create_database.sql`
2. `create_schemas.sql`
3. `create_roles.sql`
4. `grant_permissions.sql`

O primeiro script deve ser executado no banco administrativo
`postgres`, fora de uma transação.

Os demais devem ser executados no banco `financial_analytics`
com o usuário administrativo.

Definir as senhas dos usuários localmente, sem inseri-las
nos scripts versionados.

### Variáveis de ambiente

Criar uma cópia do arquivo `.env.example`:

```powershell
Copy-Item .env.example .env
```

Preencher as configurações e credenciais locais.

### Teste de conectividade

```powershell
.\.venv\Scripts\python.exe scripts\check_database_connection.py
```

## Roadmap

### Infraestrutura e configuração

- [x] Planejamento e arquitetura do projeto
- [x] Configuração do PostgreSQL
- [x] Criação dos schemas
- [x] Configuração de usuários e permissões iniciais
- [x] Ambiente virtual Python
- [x] Gerenciamento de dependências
- [x] Integração Python e PostgreSQL
- [x] Versionamento inicial no GitHub

### Engenharia de dados

- [ ] Integração com a API BCB PTAX
- [ ] Pipeline de taxas cambiais
- [ ] Geração de dados financeiros sintéticos
- [ ] Implementação das tabelas relacionais
- [ ] Desenvolvimento dos processos ETL
- [ ] Construção do Data Mart financeiro
- [ ] Desenvolvimento das views analíticas

### Business Intelligence

- [ ] Integração PostgreSQL e Power BI
- [ ] Desenvolvimento do modelo semântico
- [ ] Implementação das medidas DAX
- [ ] Conversão dinâmica de moedas
- [ ] Desenvolvimento dos dashboards

### Qualidade e publicação

- [ ] Testes automatizados
- [ ] Validação dos indicadores financeiros
- [ ] Avaliação de desempenho
- [ ] Documentação técnica
- [ ] Release v1.0.0
- [ ] Publicação profissional

## Fontes de dados

- Dados financeiros sintéticos — ambiente empresarial fictício.
- [Banco Central do Brasil — API PTAX](https://dadosabertos.bcb.gov.br/dataset/dolar-americano-usd-todos-os-boletins-diarios) — fonte cambial planejada.

O projeto possui finalidade educacional e de demonstração
profissional. Não utiliza informações financeiras corporativas
confidenciais.

## Autor | Author

**Rafael Silva**

Data Analytics & Business Intelligence

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/rafaelsilva-data/)
[![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/rafaelsilva-data)

---

<p align="center">
  <strong>From financial data to strategic intelligence.</strong>
</p>
