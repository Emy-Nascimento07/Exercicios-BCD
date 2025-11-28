# Function é semelhante a uma Stored procedure, porém ela só retorna um único valor
# Portanto, podem ser usadas diretamente SELECTS, WHERE e funções como SUM
DELIMITER $$

CREATE FUNCTION nome_da_funcao(parametro TIPO)
RETURNS TIPO
DETERMINISTIC
BEGIN
...lógica...
	RETURN valor
END $$

DELIMITER :