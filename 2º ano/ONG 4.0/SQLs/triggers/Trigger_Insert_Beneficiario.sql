-- Esta trigger serve para documentar na tabela "audiBeneficiario" sempre que um Usuário fizer um insert na tabela "tb_beneficiario"

delimiter $
create trigger trInsert_Beneficiario
	after insert on tb_beneficiario
		for each row
			begin
				insert into audiBeneficiario set
					Usuario = user(),
					Beneficiario_Criado = new.nm_beneficiario,
					Tipo_Alteracao = 'INSERT',
					Data_Alteracao = now();
			end $
delimiter ;
