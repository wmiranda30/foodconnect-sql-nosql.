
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
