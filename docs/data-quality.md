
# Qualidade de Dados

## DQ-001 — Boletins de fechamento redundantes

### Fonte

Banco Central do Brasil — API PTAX.

### Ocorrência

Em 23/04/2025 foram identificados dois boletins de fechamento
USD/BRL com timestamps distintos e valores cambiais idênticos.

| Timestamp | Compra | Venda |
|---|---:|---:|
| 2025-04-23 13:06:30.416 | 5.6874 | 5.6880 |
| 2025-04-23 13:06:30.443 | 5.6874 | 5.6880 |

### Impacto

A granularidade proposta determina uma única cotação de
fechamento por data e par de moedas.

### Regra de tratamento

- Preservar todos os boletins na camada staging.
- Validar se os valores dos fechamentos são equivalentes.
- Selecionar o fechamento mais recente utilizando ROW_NUMBER.
- Interromper o processamento caso existam taxas conflitantes.

### Reconciliação esperada

- Boletins de fechamento na origem: 747
- Registros redundantes: 1
- Cotações únicas previstas no Core: 746

### Status

Regra implementada. Resolvido e validado.
