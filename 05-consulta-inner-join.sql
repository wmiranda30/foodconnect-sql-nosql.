
SELECT
    c.nome,
    p.produto,
    p.valor
FROM dbo.Clientes AS c
INNER JOIN dbo.Pedidos AS p
    ON c.id_cliente = p.id_cliente
ORDER BY c.nome;
