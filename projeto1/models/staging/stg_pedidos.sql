with pedidos as (
    SELECT
    id as pedido_id,
    cliente_id,
    endereco_id,
    data_pedido,
    status
    FROM {{ source('ecommerce', 'pedidos') }}
)

SELECT * FROM pedidos