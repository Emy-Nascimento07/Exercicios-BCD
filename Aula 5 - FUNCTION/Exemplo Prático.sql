# EX: Vamos supor que precisamos descobrir rápido o valor q um cliente X já gastou na livraria

DELIMITER $$

CREATE FUNCTION fn_TotalGastoCliente(p_ClienteID INT)
RETURNS DECIMAL(8,2)
DETERMINISTIC
BEGIN
	DECLARE v_total_gasto DECIMAL(8,2); #Variável local para armazenar o resultado da soma
    
    SELECT SUM(Total) INTO v_total_gasto #Calculamos a soma e armazenamos na variável
    FROM Pedidos
    WHERE ClienteID = p_ClienteID;
    
    RETURN v_total_gasto;
END$$

DELIMITER ; 

# Chamando a função em uma consulta
SELECT Nome, Email, fn_TotalGastoCliente(2) AS TotalGasto
FROM Clientes;