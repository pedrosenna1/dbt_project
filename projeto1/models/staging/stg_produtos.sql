with produtos as (
    select
        id as produto_id,
        nome as nome_produto,
        descricao as descricao_produto,
        categoria_id,
        preco as preco_produto,
        marca as marca_produto,
        estoque as estoque_produto,
        data_cadastro as data_cadastro_produto
    
    from {{ source('ecommerce', 'produtos') }}
)

select * from produtos