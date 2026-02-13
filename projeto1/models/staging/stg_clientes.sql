with clientes as (
    select
        id as cliente_id,
        nome as nome_cliente,
        email as email_cliente,
        telefone as telefone_cliente,
        data_registro as data_cadastro_cliente
    from {{ source('ecommerce', 'clientes') }}
)

SELECT * FROM clientes