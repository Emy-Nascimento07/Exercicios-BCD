#1
-- Criando a tabela --
CREATE TABLE LogLivros(
ID_Log INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
LivroID INT NOT NULL,
Titulo VARCHAR(150) NOT NULL,
DataCadastro DATETIME NOT NULL
);

DELIMITER $$

CREATE TRIGGER trg_LogNovoLivro
AFTER INSERT ON Livros
FOR EACH ROW
BEGIN
	INSERT INTO LogLivros(LivroID, Titulo, DataCadastro)
	VALUES (NEW.ID, NEW.Titulo, NOW());
END $$
DELIMITER ;

-- Testando --
INSERT INTO Livros(Titulo, Autor, ISBN, Preco, Estoque)
VALUES ("Para Todos Os Garotos Que Já Amei", "Jenny Han", "978-8580577266", 31.00, 15);

SELECT * FROM LogLivros;


#2
DELIMITER $$

CREATE TRIGGER trg_ImpedirPrecoNegativo
BEFORE UPDATE ON Livros
FOR EACH ROW
BEGIN
	IF (NEW.Preco < 0) THEN
		SIGNAL SQLSTATE '45000' 
			SET MESSAGE_TEXT = 'O preço não pode ser negativo';
	END IF;
END $$
DELIMITER ;

-- Testando --
UPDATE Livros
SET Preco = -1.00
WHERE ID = 2;


#3
-- Criando tabela --
CREATE TABLE LogSalarios(
	ID_Log INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    FuncionarioID INT NOT NULL,
    SalarioAntigo DECIMAL(8,4) NOT NULL,
    SalarioNovo DECIMAL(8,4) NOT NULL,
    DataAlteracao DATETIME NOT NULL
);

DELIMITER $$
CREATE TRIGGER trg_LogAlteracaoSalario
AFTER UPDATE ON Funcionarios
FOR EACH ROW
BEGIN
	IF (NEW.Salario <> OLD.Salario) THEN
		INSERT INTO LogSalarios(FuncionarioID, SalarioAntigo, SalarioNovo, DataAlteracao)
        VALUES (NEW.ID, OLD.Salario, NEW.Salario, NOW());
	END IF;
END $$
DELIMITER ;

-- Testando --
UPDATE Funcionarios
SET Salario = 4500.00
WHERE ID = 2;

SELECT * FROM LogSalarios;


#4
DELIMITER $$

CREATE TRIGGER trg_ImpedirExclusaoComPedidos
BEFORE DELETE ON Clientes
FOR EACH ROW
BEGIN
	DECLARE v_contagem INT;
    
	SELECT COUNT(*) INTO v_contagem
    FROM Pedidos
    WHERE ClienteID = OLD.ClienteID;
    
    IF (v_contagem > 0) THEN
		SIGNAL SQLSTATE '45000' 
			SET MESSAGE_TEXT = 'Erro: Não foi possível excluir o cliente';
	END IF;
    
END $$

DELIMITER ;

#5
DELIMITER $$

CREATE TRIGGER trg_AtualizaTotalPedidoAoExcluirItem
AFTER DELETE ON Itenspedido
FOR EACH ROW
BEGIN

    UPDATE Pedidos
    SET Total = Total - (OLD.Quantidade * OLD.PrecoUnitario)
    WHERE ID = OLD.PedidoID;
    
END $$
DELIMITER ;

-- Testando --
DELETE FROM ItensPedido
WHERE ID = 2;