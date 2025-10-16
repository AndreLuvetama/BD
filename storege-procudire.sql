use comercio;
-- criando ps
select 'andre'
DELIMITER $ -- Muda o delimitador de ; para $
CREATE procedure nome()
begin
    select 'UNIVERSIDADE DOS DADOS' AS EMPRESA;
   end
   $
   -- chamando ps
delimiter 
call nome()

DELIMITER $
CREATE PROCEDURE CONTA()
  BEGIN 
	SELECT 10 + 10 AS CONTA;
END 
CALL CONTA();

DELIMITER $
create PROCEDURE CONTA2(NUMERO1 INT, NUMERO2 INT)
BEGIN 
	SELECT NUMERO1 + NUMERO2 AS CONTA;
END 
$
    DELIMITER $
    -- CALL CONTA2(23, 98)$
	CALL CONTA2(25, 74)$
    
    delimiter #
    create procedure cad_curso(P_NOME VARCHAR(30), P_HORAS INT(30), P_PRECO FLOAT(10,2))
    begin 
			INSERT INTO CURSO VALUES(NULL, P_NOME, P_HORAS, P_PRECO);
    end
    #
    DELIMITER #
    CALL CAD_CURSO('JAVASCRIPT', 30, 290.00);
	CALL CAD_CURSO('BI', 30, 345.00);
    CALL CAD_CURSO('ANALISE DE DADOS', 30, 123.00);
    CALL CAD_CURSO('BANCO DE DADOS', 30, 431.00);
	DELIMITER #
    create procedure busca_curso(P_CURSO INT)
     BEGIN
		SELECT NOME, HORAS, VALOR FROM CURSO;
	 END
    #
    
    
    
    


