delimiter $
create procedure spPessoasporbairro(in nm_bairro varchar(100) )
begin
	select b.cd_bairro, b.nm_bairro,
		(select count(*)
			from tb_beneficiario as be
				where be.cd_bairro = b.cd_bairro
					and be.cd_beneficiario in(
						select cd_beneficiario from tb_vulnerabilidade)) as Pessoas
						from tb_bairro as b
							where b.nm_bairro = nm_bairro;								
end $
delimiter ;

drop procedure spPessoasporbairro;

delimiter $
create procedure spbeneporgenero(in nm_genero varchar(100))
begin
    select 
        c.nm_curso as curso, count(b.cd_beneficiario) as totalgenero,
          (
    select timestampdiff(year, b.dt_nascimento, curdate())
  ) as idade
        
    from tb_beneficiario b
    join tb_beneficiarioc as bc on b.cd_beneficiario = bc.cd_beneficiario
    inner join tb_curso c on bc.cd_curso = c.cd_curso
    inner join tb_genero g on b.cd_genero = g.cd_genero

    where g.nm_genero = nm_genero
    group by c.nm_curso, c.cd_curso, g.cd_genero, b.dt_nascimento
    order by totalgenero asc;
end $
delimiter ;

delimiter $
create procedure spBenecomdep(in nm_benel varchar(100))
begin
	select b.nm_beneficiario,
    (select count(*)
		from tb_dependente as d
        where d.cd_beneficiario = b.cd_beneficiario) as qntdedependentes
		from tb_beneficiario as b
        where b.nm_beneficiario = nm_benel;
end $
delimiter ;

delimiter $
create procedure spIdadeperestado(in p_estado varchar(45))
begin
    select e.nm_estado,
           avg(timestampdiff(year, b.dt_nascimento, curdate())) as media_idade
    from tb_beneficiario b
    inner join estado_civil e on b.cd_estado_civil = e.cd_estado_civil
    where e.nm_estado = p_estado
    group by e.nm_estado;
end $
delimiter ;