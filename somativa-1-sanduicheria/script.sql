-- MODELO FÍSICO (CREATE TABLE)

CREATE TABLE Cliente (
    CodCliente INT PRIMARY KEY, 
    Nome VARCHAR(100),
    Telefone VARCHAR(20),
    Endereco VARCHAR(60)
);

CREATE TABLE Entregador (
    CodEntregador INT PRIMARY KEY,
    Nome VARCHAR(100),
    Telefone VARCHAR(20)
);

CREATE TABLE Sanduiche (
    CodSanduiche INT PRIMARY KEY, 
    Nome VARCHAR(100),
    Preco DECIMAL(10,2)
);

CREATE TABLE Pedido (
    CodPedido INT PRIMARY KEY, 
    Andamento INT,
    Data_Emissao DATE,
    CodCliente INT,
    CodEntregador INT,
    FOREIGN KEY (CodCliente) REFERENCES Cliente(CodCliente),
    FOREIGN KEY (CodEntregador) REFERENCES Entregador(CodEntregador)
);

CREATE TABLE Item_Pedido (
    CodPedido INT,
    CodSanduiche INT,
    Quantidade INT,
    PRIMARY KEY (CodPedido, CodSanduiche),
    FOREIGN KEY (CodPedido) REFERENCES Pedido(CodPedido),
    FOREIGN KEY (CodSanduiche) REFERENCES Sanduiche(CodSanduiche)
);


-- INSERÇÕES DE DADOS (INSERT INTO)

INSERT INTO Cliente (CodCliente, Nome, Telefone, Endereco)
VALUES (1, 'Lucas Moraes', '41925463789', 'Rua das Flores, 123');

INSERT INTO Entregador (CodEntregador, Nome, Telefone)
VALUES (1, 'Josiney Motoboy', '41965782654');

INSERT INTO Sanduiche (CodSanduiche, Nome, Preco)
VALUES 
(1, 'X-Tudo', 24.50),
(2, 'X-Pernil', 25.00);

INSERT INTO Pedido (CodPedido, Andamento , Data_Emissao, CodCliente, CodEntregador)
VALUES (1, 0, '2025-04-22', 1, 1);

INSERT INTO Item_Pedido (CodPedido, CodSanduiche, Quantidade)
VALUES 
(1, 1, 2), 
(1, 2, 1); 

-- CONSULTA (SELECT)

SELECT 
    p.CodPedido,
    c.Nome AS Cliente,
    p.Data_Emissao,
    e.Nome AS Entregador
FROM Pedido p
JOIN Cliente c ON p.CodCliente = c.CodCliente
JOIN Entregador e ON p.CodEntregador = e.CodEntregador
WHERE p.Andamento = 0;