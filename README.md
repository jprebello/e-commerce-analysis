# Análise de Performance de E-commerce

## Base de dados
- **Descrição:** Online Retail Dataset (Conjunto de Dados de Varejo Online)
- **Fonte:** Kaggle
- **Ferramentas:** Python (pandas), SQL, Power BI

## Objetivo do Projeto
Extrair insights de negócio a partir de dados de um e-commerce, com foco em receita, clientes, produtos e comportamento de vendas.

## Estrutura
- data
    - ecommerce.db (arquivo local)
    - online_retail.csv
- python
    - clean_data.py
- sql
    - revenue_per_invoice.sql
    - revenue_per_customer.sql
    - revenue_per_product.sql
    - cancellations_per_customer.sql
    - returns_per_product.sql
    - sales.sql
    - revenue_per_product_view.sql
- power bi
    - analysis.pbix
- requirements.txt

## Variáveis
1. InvoiceNo

    Tipo: Qualitativo Nominal (string)

    Descrição: Código do pedido (transação)

    Detalhe: Começa com "C" → Indica cancelamento

2. StockCode

    Tipo: Qualitativo Nominal (string)

    Descrição: Código do produto

    Detalhe: Cada código representa um item diferente

3. Description

    Tipo: Qualitativo Nominal (string)

    Descrição: Nome/descrição do produto

4. Quantity

    Tipo: Quantitativo Discreto (inteiro)

    Descrição: Quantidade de unidades compradas por item na transação

    Detalhe: Valores negativos → Indicam devoluções

5. InvoiceDate

    Tipo: Data/Hora (datetime)

    Descrição: Data e hora em que a transação foi realizada

7. UnitPrice

    Tipo: Quantitativo Contínuo (float)

    Descrição: Preço unitário do produto (em libra esterlina £)

7. CustomerID

    Tipo: Qualitativo Nominal (inteiro)

    Descrição: Identificador único do cliente

    Detalhe: Pode conter valores nulos (clientes não identificados)

8. Country

    Tipo: Qualitativo Nominal (string)

    Descrição: País de origem do cliente

## Limpeza e Preparação dos Dados com pandas
- Converter o tipo de InvoiceDate para data e o de CustomerID para inteiro.

- Renomear colunas (tudo em letras minúsculas e espaços como _).

- Remover possíveis espaços em branco nas colunas description e country.

- Padronizar os valores das variáveis: invoice_no e stock_code.

- Transformar "Unspecified" na coluna country em nulo.

- Salvar em banco SQLite.

## Processamento de Dados com SQL

- Criar colunas revenue (quantity * unit_price), is_cancelled (pedidos cancelados) e is_return (devoluções).

- Criar views agregando receita por stock_code, desconsiderando cancelamentos e devoluções.

- Criar consultas sobre devolução de produtos, cancelamento dos clientes, receita por produtos, receita por clientes e receita por pedidos.

## Visualização e Análise dos Dados com Power BI

- Aplicar os tipos adequados para as variáveis, pois o SQLite não preserva tipos da forma que bancos robustos fazem no Power BI.

- Criar dashboard para visualizar algumas informações importantes do negócio.

![Dashboard](figures/dashboard.png)

1. KPIs

    Receita Total, Ticket Médio, Pedidos Totais, Taxa de Devolução.

    *Foram desconsiderados os pedidos cancelados e devoluções na receita total, no ticket médio e nos pedidos totais.*

2. Gráfico de Linhas

    Receita por Período.

3. Gráfico de Barras

    Top 10 Produtos por Receita

4. Gráfico de Mapa

    Receita por Região

5. Gráfico de Colunas

    Cancelamentos por Período

## Extração de Insights

*Os insights foram extraídos através do dashboard e também de consultas feitas com SQL.*

![Receita por Produto](figures/revenue_per_product.png)

- Os 10 produtos mais rentáveis representam cerca de **10% da receita total da empresa**, sugerindo baixa concentração do faturamento em poucos produtos.

![Cancelamentos por Clientes](figures/cancellation_per_customer.png)

- Os cancelamentos não apresentaram concentração significativa em clientes específicos.

![Devoluções por Produto](figures/returns_per_product.png)

- As devoluções apresentaram forte concentração em poucos produtos. Os itens **PAPER CRAFT, LITTLE BIRDIE** e **MEDIUM CERAMIC TOP STORAGE JAR** representam juntos **mais de 50% do total de unidades devolvidas**.

![Receita por Cliente](figures/revenue_per_customer.png)

- Os 4 clientes com maior geração de receita representam aproximadamente **10% do faturamento total**, indicando concentração parcial da receita em poucos consumidores. Juntos, eles geraram mais de **800 mil libras**.

![Receita por Pedido](figures/revenue_per_invoice.png)

- O pedido que gerou mais receita envolveu cerca de **170 mil libras**.

- Há forte concentração das vendas em **países europeus**, principalmente o **Reino Unido**.

- O índice de cancelamentos permaneceu estável durante todo o período analisado.

- As devoluções possuem incidência relevante, indicando possíveis problemas de qualidade, logística ou expectativa do cliente.

- A receita apresentou crescimento principalmente no final de 2011, nos meses de **Setembro**, **Outubro** e **Novembro**.
