{{
    config(
        tags=['vendas']
    )
}}

WITH pedidos as (
    SELECT 
        pd.pedido_id,
        pd.cliente_id,
        pd.endereco_id,
        pd.data_pedido,
        pd.status,
        ipd.produto_id,
        ipd.quantidade,
        ipd.preco_unitario,
        ipd.subtotal
    FROM {{ ref('stg_pedidos') }} pd
    INNER JOIN {{ ref('stg_itens_pedidos') }} ipd
        ON pd.pedido_id = ipd.pedido_id
),
pedidos_produtos as (
    SELECT
        p.pedido_id,
        p.cliente_id,
        p.endereco_id,
        p.data_pedido,
        p.status,
        p.produto_id,
        p.quantidade,
        p.preco_unitario,
        p.subtotal,
        pdct.nome_produto,
        pdct.categoria_id,
        pdct.preco_produto,
        pdct.marca_produto,
        pdct.estoque_produto,
        pdct.data_cadastro_produto

     FROM pedidos as p
    INNER JOIN {{ ref('stg_produtos') }} pdct
        ON p.produto_id = pdct.produto_id
)

SELECT * FROM pedidos_produtos