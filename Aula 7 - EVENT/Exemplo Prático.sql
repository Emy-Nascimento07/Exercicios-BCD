-- Criar um evento diário para registrar livros com baixo estoque

CREATE TABLE AlertasEstoque (
	ID INT PRIMARY KEY AUTO_INCREMENT,
    LivroID INT,
    Titulo VARCHAR(255),
    EstoqueAtual INT,
    DataVerificacao DATETIME
);

-- Criando evento --
DELIMITER $$

CREATE EVENT evt_VerificaEstoqueDiario
ON SCHEDULE EVERY 1 DAY -- Deve rodar a cada 24 horas --
STARTS TIMESTAMP(CURRENT_DATE, '23:00:00') -- Deve rodar sempre às 23 horas--
DO
BEGIN
	INSERT INTO AlertasEstoque (LivroID, Titulo, EstoqueAtual, DataVerificacao)
    SELECT ID, Titulo, Estoque, NOW()
    FROM Livros
    WHERE Estoque < 10;
END$$

DELIMITER ;
