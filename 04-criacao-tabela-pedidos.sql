
-- FoodConnect: criacao da tabela Pedidos e dados ficticios
-- Executar depois do arquivo 02-estrutura-e-dados.sql

USE FoodConnect_Lab;
GO

-- Criar a tabela somente se nao existir
IF OBJECT_ID('dbo.Pedidos', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Pedidos (
        id_pedido INT PRIMARY KEY,
        id_cliente INT NOT NULL,
        produto VARCHAR(100),
        valor DECIMAL(10,2),
        data_pedido DATE,
        FOREIGN KEY (id_cliente)
            REFERENCES dbo.Clientes(id_cliente)
    );
END;
GO

-- Cadastrar pedidos sem duplicar IDs existentes
INSERT INTO dbo.Pedidos
    (id_pedido, id_cliente, produto, valor, data_pedido)
SELECT
    novos.id_pedido,
    novos.id_cliente,
    novos.produto,
    novos.valor,
    novos.data_pedido
FROM (VALUES
    (101, 1, 'Pizza',      39.90, '2026-11-20'),
    (102, 2, 'Hambúrguer', 25.50, '2026-11-20'),
    (103, 1, 'Suco',        8.00, '2026-11-20'),
    (104, 3, 'Marmita',    22.90, '2026-11-20'),
    (105, 5, 'Salada',     18.90, '2026-11-20')
) AS novos
    (id_pedido, id_cliente, produto, valor, data_pedido)
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.Pedidos AS atuais
    WHERE atuais.id_pedido = novos.id_pedido
);
GO

-- Conferir os pedidos cadastrados
SELECT *
FROM dbo.Pedidos
ORDER BY id_pedido;
GO
