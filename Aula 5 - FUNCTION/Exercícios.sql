USE LivrariaOLeitorAlado;
#1
DELIMITER $$

CREATE FUNCTION fn_CalcularValorTotalEstoque(p_LivroID INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_total DECIMAL(10,2);
    
    SELECT (Preco * Estoque) INTO v_total
    FROM Livros 
    WHERE ID = p_LivroID;
        
    RETURN v_total;
END$$
DELIMITER ;

SELECT fn_CalcularValorTotalEstoque(2);

#2
DELIMITER $$

CREATE FUNCTION fn_ObterNomeCliente(p_ClienteID INT)
RETURNS VARCHAR(255)
DETERMINISTIC
BEGIN
	DECLARE v_nome VARCHAR(255);
    
    SELECT Nome INTO v_nome
    FROM Clientes
    WHERE ID = p_ClienteID;
    
    RETURN v_nome;
END$$
DELIMITER ;

SELECT fn_ObterNomeCliente(6);

#3
DELIMITER $$

CREATE FUNCTION fn_ContarPedidosCliente(p_ClienteID INT)
RETURNS INT
DETERMINISTIC
BEGIN
	DECLARE v_pedidos INT;
    
    SELECT COUNT(*) INTO v_pedidos
    FROM Pedidos
    WHERE ClienteID = p_ClienteID;
    
    RETURN v_pedidos;
END$$
DELIMITER ;

SELECT fn_ContarPedidosCliente(2);

#4
DELIMITER $$

CREATE FUNCTION fn_VerificarDisponibilidadeLivro(p_LivroID INT)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
	DECLARE v_estoque INT;
    
    SELECT Estoque INTO v_estoque
    FROM Livros
    WHERE ID = p_LivroID;
    
    IF (v_estoque > 10) THEN
		RETURN "Disponível";
    ELSEIF (Estoque BETWEEN 1 AND 10) THEN
		RETURN "Estoque Baixo";
    ELSE 
		RETURN "Esgotado";
    END IF;
END$$
DELIMITER ;
    
SELECT fn_VerificarDisponibilidadeLivro(1);
    
#5 
DELIMITER $$

CREATE FUNCTION fn_MediaGastoPorPedido(p_ClienteID INT) 
RETURNS DECIMAL(8,4)
DETERMINISTIC
BEGIN
	
    DECLARE v_total DECIMAL(8,4);
    
    SELECT AVG(Total) INTO v_total
    FROM Pedidos
    WHERE ClienteID = p_ClienteID;
    
    RETURN v_total;
END $$
DELIMITER ;

SELECT fn_MediaGastoPorPedido(1);