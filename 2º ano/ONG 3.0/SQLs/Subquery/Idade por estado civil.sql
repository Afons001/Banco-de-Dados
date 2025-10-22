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