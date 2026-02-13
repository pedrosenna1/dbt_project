with itens_pedidos as (
    SELECT
    pedido_id,
    produto_id,
    quantidade,
    preco_unitario,
    subtotal
    FROM {{ source('ecommerce', 'itens_pedidos') }}
)

SELECT * FROM itens_pedidos