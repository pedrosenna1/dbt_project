WITH pagamentos as (
    SELECT 
    pg.pagamento_id,
    pg.pedido_id,
    pg.valor,
    pg.metodo,
    pg.status as status_pagamento,
    pg.data_pagamento,
    pd.cliente_id,
    pd.endereco_id,
    pd.data_pedido,
    pd.status as status_pedido
    FROM {{ ref('stg_pagamentos') }} as pg
    RIGHT JOIN {{ ref('stg_pedidos') }} as pd ON pg.pedido_id = pd.pedido_id
)

SELECT * FROM pagamentos