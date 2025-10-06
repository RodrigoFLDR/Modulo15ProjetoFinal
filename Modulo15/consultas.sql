SELECT * FROM Produto;

SELECT * FROM Cliente WHERE Nome = 'Joao Silva';

SELECT e.ID_Encomenda, c.Nome AS Cliente, p.Metodo AS Metodo_Pagamento
FROM Encomenda e
JOIN Cliente c ON e.ID_Cliente = c.ID_Cliente
JOIN Pagamento p ON e.ID_Encomenda = p.ID_Encomenda;

SELECT COUNT(*) AS Total_Clientes FROM Cliente;
SELECT AVG(Valor) AS Valor_Medio_Pago FROM Pagamento;
SELECT SUM(Quantidade) AS Total_Produtos_Vendidos FROM Itens_Encomenda;

UPDATE Cliente SET Morada = 'Rua Novas Vistas' WHERE ID_Cliente = 1;

DELETE FROM Pagamento WHERE ID_Pagamento = 5;
DELETE FROM Encomenda WHERE ID_Encomenda = 5;