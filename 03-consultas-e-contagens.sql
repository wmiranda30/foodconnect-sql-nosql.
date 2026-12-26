SELECT COUNT(*) AS Total_Clientes
FROM dbo.Clientes;
SELECT COUNT(*) AS Total_Sao_Luis
FROM dbo.Clientes
WHERE cidade = 'São Luís';
