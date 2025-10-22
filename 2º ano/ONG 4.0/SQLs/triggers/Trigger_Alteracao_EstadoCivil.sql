-- Esta trigger serve para documentar as alterações feitas nos estados civis dos beneficiarios
delimiter $
create trigger trUpdate_EstadoCivil
	after update on tb_beneficiario
		for each row
			begin
            
				declare estado_antigo varchar(20);
                declare estado_novo varchar(20);
                declare nome_beneficiario varchar(100);
                declare CPF char(11);
                
                -- pega o cpf
                select cd_cpf into CPF from tb_beneficiario
					where cd_beneficiario = new.cd_beneficiario;
                
                -- pega o nome do beneficiário
                select nm_beneficiario  into nome_beneficiario from tb_beneficiario
					where cd_beneficiario = new.cd_beneficiario;
                
				-- pega o Estado Civil anterior
				select nm_estado into estado_antigo from estado_civil
					where cd_estado_civil = old.cd_estado_civil;
                
                -- pega o Estado Civil atualizado
				select nm_estado into estado_novo from estado_civil
					where cd_estado_civil = new.cd_estado_civil;
                
                insert into audiEstadoCivil set
                Usuario = user(),
                Beneficiario = nome_beneficiario,
                CPF_Beneficiario = CPF,
				Estado_Civil_Antigo = estado_antigo,
				Estado_Civil_Novo = estado_novo,
				Data_Alteracao = now();
			end $
delimiter ;
