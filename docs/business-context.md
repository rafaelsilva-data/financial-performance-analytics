
# Contexto de Negócio

## Visão Geral

O Financial Performance Analytics simula as operações
financeiras da Vertex Industrial Group, uma empresa
industrial fictícia com operações diversificadas.

O projeto foi desenvolvido para demonstrar aplicações
de engenharia de dados, controladoria, planejamento
financeiro e Business Intelligence.

## Objetivos de Negócio

- Monitorar o desempenho financeiro corporativo.
- Analisar receitas, custos e despesas.
- Construir uma DRE gerencial.
- Comparar valores realizados e orçados.
- Avaliar resultados por unidade de negócio.
- Analisar rentabilidade por centro de custos.
- Avaliar impactos das variações cambiais.
- Apoiar decisões estratégicas.

## Estrutura Organizacional

A empresa possui quatro unidades de negócio:

- Industrial Operations
- Logistics & Distribution
- Commercial & Services
- Corporate Services

Cada unidade possui quatro centros de custos,
totalizando 16 centros de custos.

## Escopo Financeiro

- Receita líquida
- Custos dos produtos e serviços vendidos
- Despesas operacionais
- Depreciação e amortização
- Receitas e despesas financeiras
- Impostos sobre o lucro
- Resultado financeiro

## Cenários

- Actual: valores realizados.
- Budget: valores orçados.

## Período de Análise

- Actual: janeiro de 2024 a novembro de 2026.
- Budget: janeiro de 2024 a dezembro de 2026.

## Gestão Multimoeda

A moeda base do projeto é o dólar americano (USD).

Os valores realizados serão convertidos para reais (BRL)
utilizando a taxa média mensal de fechamento de venda
da PTAX, respeitando a competência financeira.

As taxas orçamentárias serão definidas separadamente
durante a modelagem do orçamento.

## Granularidade

Cada registro financeiro representa um valor mensal
por conta contábil, centro de custos e cenário.

## Natureza dos Dados

Os dados financeiros são sintéticos e não representam
informações confidenciais de empresas reais.

Os dados cambiais históricos são provenientes da
API PTAX do Banco Central do Brasil.

## Idioma

- Documentação principal: Português Brasileiro.
- Banco de dados: Inglês.
- Scripts e comentários técnicos: Inglês.
- Dashboards e indicadores: Inglês.
