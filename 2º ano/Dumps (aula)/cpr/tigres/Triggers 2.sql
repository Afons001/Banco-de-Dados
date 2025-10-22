delimiter $
create trigger trInsereAuditoria_revendedor
	after insert on tb_revendedor
		for each row
			begin
				insert into audirevend set
					codigo = new.cd_revendedor,
                    usuario = user(),
                    acao = 'Cadastrou',
                    data_acao = curdate(),
                    hora_acao = curtime();
			end $
delimiter ;

delimiter $
create trigger trInsereAuditoria_salario
	before update on tb_revendedor
		for each row
			begin
				insert into audiSal set
                usuario = user(),
                codigo = new.cd_revendedor,
                data_auditoria = curdate(),
                hora_auditoria = curtime(),
                salario_atual = old.vl_salario,
                salario_novo = new.vl_salario;
			end $
delimiter ;

drop trigger trInsereAuditoria_salario;