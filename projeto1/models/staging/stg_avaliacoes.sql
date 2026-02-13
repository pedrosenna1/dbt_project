with avaliacoes as (
    select 
        cliente_id,
        produto_id,
        nota,
        comentario,
        data_avaliacao
    from {{ source('ecommerce', 'avaliacoes') }}
)

select * from avaliacoes