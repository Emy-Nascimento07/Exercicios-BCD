CREATE TRIGGER nome_do_trigger
{BEFORE | AFTER} #Define se o trigger acontece antes ou depois do evento 
{INSERT | UPDATE | DELETE} 
ON nome_tabela
FOR EACH ROW # Indica que o trigger será executado para cada linha
BEGIN
-- Lógica --
END;