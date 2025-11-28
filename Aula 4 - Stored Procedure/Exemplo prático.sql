USE LivrariaOLeitorAlado;

DELIMITER $$

CREATE PROCEDURE sp_AdicionarLivro(
	p_Titulo VARCHAR(255),
    p_Autor VARCHAR(255),
    p_ISBN VARCHAR(20),
    p_Preco DECIMAL(6,2),
    p_Estoque INT
)
BEGIN
	INSERT INTO Livros (Titulo, Autor, ISBN, Preco, Estoque)
    VALUES (p_Titulo, p_Autor, p_ISBN, p_Preco, p_Estoque);
END$$

DELIMITER ; #Retorna o delimitador do código como ;

# Para executar o procedure, usamos o CALL
CALL sp_AdicionarLivro(
	'Dom Casmurro',
    'Machado de Assis',
    '978-8535914849',
    19.99,
    50
);

