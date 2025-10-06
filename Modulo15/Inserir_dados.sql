INSERT INTO Cliente (Nome, Telefone, Morada, Email, NIF) VALUES
('Joao Silva', '917056976', 'Rua Do Sol', 'joao@email.com', '765690987'),
('Maria Antunes', '913657098', 'Rua Da Lua', 'maria@email.com', '468654098'),
('Ana Moca', '913689462', 'Avenida Central', 'ana@email.com', '375096314'),
('Carlos Fidalgo', '912876043', 'Rua Cardoso', 'carlos@email.com', '745204781'),
('Beatriz Rocha', '916789012', 'Avenida do Norte', 'bia@email.com', '736493640');

INSERT INTO Produto (Nome, Descricao, Preco, Quantidade_Stock) VALUES
('Teclado', 'Teclado mecânico', 59.90, 30),
('Rato', 'Rato sem fios', 25.50, 50),
('Monitor', 'Monitor 24 polegadas Full HD 160Hz', 150.00, 20),
('Portátil', 'Laptop i5 8GB RAM', 650.00, 10),
('Fones', 'Fones Bluetooth', 40.00, 40);

INSERT INTO Transportadora (Nome, Telefone, Prazo_Entrega) VALUES
('CTT', '210471616', 5),
('DHL', '222222222', 3),
('FedEx', '233333333', 4),
('UPS', '244444444', 6),
('Chronopost', '255555555', 2);

INSERT INTO Encomenda (Data_Encomenda, Estado, ID_Cliente, ID_Transportadora) VALUES
('2025-09-01', 'Paga', 1, 1),
('2025-09-02', 'A enviar', 2, 2),
('2025-09-03', 'Entregue', 3, 3),
('2025-09-04', 'Cancelada', 4, 4),
('2025-09-05', 'Pendente', 5, 5);

INSERT INTO Pagamento (Metodo, Valor, Data_Pagamento, Estado, ID_Encomenda) VALUES
('Cartão', 59.90, '2025-09-01', 'Confirmado', 1),
('PayPal', 25.50, '2025-09-02', 'Pendente', 2),
('MBWay', 150.00, '2025-09-03', 'Confirmado', 3),
('Cartão', 650.00, '2025-09-04', 'Cancelado', 4),
('Cartão', 40.00, '2025-09-05', 'Pendente', 5);

INSERT INTO Itens_Encomenda (ID_Encomenda, ID_Produto, Quantidade, Preco_Unitario) VALUES
(1, 1, 1, 59.90),
(1, 2, 1, 25.50),
(2, 3, 1, 150.00),
(3, 4, 1, 650.00),
(4, 5, 1, 40.00);