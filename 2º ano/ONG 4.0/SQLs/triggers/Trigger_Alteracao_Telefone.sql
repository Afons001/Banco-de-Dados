-- Esta trigger serve para documentar alterações nos números de telefone dos beneficiarios
delimiter $
create trigger trUpdate_Contato
	after update on tb_contato
		for each row
			begin
				-- declarando a "variável" que irei usar para que na tabela de auditoria apareça os nomes dos beneficiarios
				declare nome_beneficiario varchar(100);
                
                -- pega o nome do beneficiário
                select nm_beneficiario 
				into nome_beneficiario
				from tb_beneficiario
				where cd_beneficiario = new.cd_beneficiario;
                
                insert into audiContato set
                Usuario = user(),
                Beneficiario = nome_beneficiario,
                Telefone_Antigo = old.cd_telefone,
				Telefone_Novo = new.cd_telefone,
				Data_Alteracao = now();
			end $
delimiter ;
