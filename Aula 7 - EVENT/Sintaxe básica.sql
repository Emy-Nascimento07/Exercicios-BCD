# EVENT: Bloco de código que é executado em um agendamento predefinido.
# Pré-requisito:
SET GLOBAL event_scheduler = ON;

# Sintaxe básica:
CREATE EVENT nome_do_evento
ON SCHEDULE EVERY <intervalo>
[STARTS <timestamp>]
DO
BEGIN
-- comandos --

END;