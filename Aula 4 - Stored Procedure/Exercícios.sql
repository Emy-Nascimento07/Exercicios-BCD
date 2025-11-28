USE LivrariaOLeitorAlado;

#1
DELIMITER $$

CREATE PROCEDURE sp_RegistrarCliente (
	p_Nome VARCHAR(200),
    p_Email VARCHAR(200),
    p_Telefone VARCHAR(20)
)
BEGIN

INSERT INTO Clientes (Nome, Email, Telefone)
VALUES (p_Nome, p_Email, p_Telefone);

END $$
DELIMITER ;

CALL sp_RegistrarCliente(
	'João Vitor Souza Paula Monteiro',
    'Joao.mont@email.com',
    '18991057819'
);

#2
DELIMITER $$

CREATE PROCEDURE sp_ConsultarPedidosCliente (
p_ClienteID INT
)

BEGIN

SELECT ID, DataPedido, Total
FROM Pedidos
WHERE ClienteID = p_ClienteID;

END $$
DELIMITER ;

CALL sp_ConsultarPedidosCliente(2);

#3

DELIMITER $$

CREATE PROCEDURE sp_AplicarDescontoLivro (
	p_LivroID INT,
    p_PercentualDesconto DECIMAL(5,2)
)

BEGIN

UPDATE Livros
SET Preco = Preco * (1 - p_PercentualDesconto / 100)
WHERE ID = p_LivroID;

END $$
DELIMITER ;

CALL sp_AplicarDescontoLivro(
	3, 
    5.00 #5%
);

#4

DELIMITER $$

CREATE PROCEDURE sp_AdicionarItemPedido (
	p_PedidoID INT,
    p_LivroID INT,
    p_Quantidade INT
)

BEGIN

INSERT INTO ItensPedido(PedidoID, LivroID, Quantidade, PrecoUnitario)
VALUES (p_PedidoID, p_LivroID, p_Quantidade, 
(SELECT Preco FROM Livros WHERE ID = p_LivroID));

UPDATE Pedidos
SET Total = Total + (p_Quantidade * (SELECT Preco FROM Livros WHERE ID = p_LivroID))
WHERE ID = p_PedidoID;

END$$
DELIMITER ; 

CALL sp_AdicionarItemPedido(
	1,
    3, 
    5
);


#5
DELIMITER $$

CREATE PROCEDURE sp_ContarLivrosPorAutor(
	p_Autor VARCHAR(250)
)

BEGIN

SELECT COUNT(*) AS p_TotalLivros
FROM Livros L
WHERE Autor = p_Autor;

END$$
DELIMITER ;

CALL sp_ContarLivrosPorAutor (
	'Machado de Assis'
);
