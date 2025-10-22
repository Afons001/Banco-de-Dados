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