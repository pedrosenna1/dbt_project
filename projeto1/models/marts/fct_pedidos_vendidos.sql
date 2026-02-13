{{ 
config(
    tags=['vendas']
) 
}}

SELECT 
*,
CASE WHEN estoque_produto < 50 THEN 'Alerta' ELSE 'OK' END as estoque_status
FROM {{ ref('int_pedidos_vendidos') }}