with carrinho as (
    SELECT
    cliente_id,
    produto_id,
    quantidade,
    data_adicionado
    FROM {{ source('ecommerce', 'carrinho') }}
)

SELECT * FROM carrinho