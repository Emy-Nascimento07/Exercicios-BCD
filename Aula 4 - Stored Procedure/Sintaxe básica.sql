USE LivrariaOLeitorAlado;

# STORED PROCEDURE: Um conjunto de comandos sql que são salvos no banco de dados.
# Ao invés de reescrever o bloco sempre que precisar, apenas chama o procedimento pelo nome.

DELIMITER $$ # Diz para o código não encerrar em ;, mas sim em $$

CREATE PROCEDURE nome_do_procedimento(parametro1 TIPO, parametro2 TIPO)
BEGIN
# comandos...
END$$

DELIMITER;