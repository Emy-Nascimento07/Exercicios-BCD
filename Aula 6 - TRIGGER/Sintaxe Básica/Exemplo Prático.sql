# Criar um trigger para atualizar o estoque após uma venda

DELIMITER $$

CREATE TRIGGER trg_AtualizarEstoqueAposVenda
AFTER INSERT ON ItensPedido # Trigger dispara depois que uma nova linha é inserida na tabela ItensPedido
FOR EACH ROW
BEGIN
	UPDATE Livros
    SET Estoque = Estoque - NEW.Quantidade # NEW = Nova linha criada na tabela ItensPedido
    WHERE ID = NEW.LivroID;
END $$

DELIMITER ;