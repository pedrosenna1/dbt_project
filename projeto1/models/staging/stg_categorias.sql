with categorias as (
    SELECT
    id as categoria_id,
    nome as nome_categoria
    FROM {{ source('ecommerce', 'categorias') }}
)

SELECT * FROM categorias