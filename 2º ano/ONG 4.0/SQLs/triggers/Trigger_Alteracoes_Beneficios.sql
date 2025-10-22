-- Esta trigger serve para documentar na tabela "audiBeneficios" sempre que houver algum update na tabela "tb_beneficiarioBE", afim de monitorar as alterações dos benefícios dos beneficiários
delimiter $
create trigger trUpdate_Beneficio
	after update on tb_beneficiarioBE
		for each row
			begin
				/* declarando as "variáveis" que irei usar para que na tabela de auditoria apareça os 
                nomes dos beneficios e os nomes dos beneficiarios, ao invés de aparecer os códigos deles 
                (assim fica mais fácil de saber o que foi mudado) */
				declare nome_beneficiario varchar(100);
				declare beneficio_antigo varchar(100);
				declare beneficio_novo varchar(100);

				-- pega o nome do beneficiário
				select nm_beneficiario 
				into nome_beneficiario
				from tb_beneficiario
				where cd_beneficiario = new.cd_beneficiario;

				-- pega o benefício anterior
				select nm_beneficio
				into beneficio_antigo
				from tb_beneficio
				where cd_beneficio = old.cd_beneficio;

				-- pega o benefício atualizado
				select nm_beneficio
				into beneficio_novo
				from tb_beneficio
				where cd_beneficio = new.cd_beneficio;

				insert into audiBeneficios set
					Usuario = user(),
					Beneficio_Anterior = beneficio_antigo,
					Beneficio_Posterior = beneficio_novo,
					Beneficiario_Afetado = nome_beneficiario,
					Data_Alteracao = now();
			end $
delimiter ;
