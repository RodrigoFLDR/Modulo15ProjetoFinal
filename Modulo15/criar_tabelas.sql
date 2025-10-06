Create DATABASE if not EXISTS LojaOnline;
Use LojaOnline;

CREATE TABLE Cliente (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY ,
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Telefone VARCHAR(20),
    Morada VARCHAR(200),
    NiF varchar(9) Unique Not null
);

CREATE TABLE Produto (
    ID_Produto INT AUTO_INCREMENT PRIMARY KEY ,
    Nome VARCHAR(100) NOT NULL,
    Descricao TEXT,
    Preco DECIMAL(10,2) NOT NULL,
    Quantidade_stock INT NOT NULL
);

CREATE TABLE Transportadora (
    ID_Transportadora INT AUTO_INCREMENT PRIMARY KEY ,
    Nome VARCHAR(100) NOT NULL,
    Telefone VARCHAR(20),
    Prazo_Entrega INT
);

CREATE TABLE Encomenda (
    ID_Encomenda INT AUTO_INCREMENT PRIMARY KEY ,
    Data_Encomenda DATE NOT NULL,
    Estado VARCHAR(50),
    ID_Cliente INT,
    ID_Transportadora INT,
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente),
    FOREIGN KEY (ID_Transportadora) REFERENCES Transportadora(ID_Transportadora)
);

CREATE TABLE Pagamento (
    ID_Pagamento INT AUTO_INCREMENT PRIMARY KEY ,
    Metodo VARCHAR(50),
    Valor DECIMAL(10,2),
    Data_Pagamento DATE,
    Estado VARCHAR(50),
    ID_Encomenda INT UNIQUE,
    FOREIGN KEY (ID_Encomenda) REFERENCES Encomenda(ID_Encomenda)
);

CREATE TABLE Itens_Encomenda (
    ID_Encomenda INT,
    ID_Produto INT,
    Quantidade INT NOT NULL,
    Preco_Unitario DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (ID_Encomenda, ID_Produto),
    FOREIGN KEY (ID_Encomenda) REFERENCES Encomenda(ID_Encomenda),
    FOREIGN KEY (ID_Produto) REFERENCES Produto(ID_Produto)
);