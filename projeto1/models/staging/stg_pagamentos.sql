with pagamentos as (
    SELECT
    id as pagamento_id,
    pedido_id,
    valor,
    metodo,
    status,
    data_pagamento
    FROM {{ source('ecommerce', 'pagamentos') }}
)

SELECT * FROM pagamentos