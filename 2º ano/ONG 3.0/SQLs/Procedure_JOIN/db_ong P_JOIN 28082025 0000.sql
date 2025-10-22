-- Mostra os Beneficiários de uma cidade específica, juntamente com o seu CPF, bairro e estado.

delimiter $
create procedure spBeneficiarios_Cidade (in cidade varchar(50))
begin
    select b.nm_beneficiario as 'Beneficiário', b.cd_cpf as 'CPF Beneficiário', ba.nm_bairro as 'Bairro', c.nm_cidade as 'Cidade', u.nm_uf as 'Estado'
    from tb_beneficiario as b
    join tb_bairro as ba on b.cd_bairro = ba.cd_bairro
    join tb_cidade as c on ba.cd_cidade = c.cd_cidade
    join tb_uf as u on c.sg_uf = u.sg_uf
    where c.nm_cidade = cidade;
end $
delimiter ;

-- Por meio do cd_beneficiario, mostra os cursos que determinado beneficiário participou.

delimiter $
create procedure spCursos_Beneficiario (in beneficiario int)
begin
    select b.nm_beneficiario as 'Beneficiário', c.nm_curso as 'Curso', bc.nm_mes as 'Mês_Início_Curso', bc.aa_curso as 'Ano_Início_Curso'
    from tb_beneficiarioC as bc
    join tb_curso as c on bc.cd_curso = c.cd_curso
    join tb_beneficiario as b on bc.cd_beneficiario = b.cd_beneficiario
    where b.cd_beneficiario = beneficiario;
end $
delimiter ;

-- Mostra os Beneficiários por meio do estado civil

delimiter $
create procedure spBeneficiarios_Estado_Civil (in estadocivil varchar(45))
begin
    select b.nm_beneficiario 'Beneficiário', b.cd_cpf 'CPF', ec.nm_estado as 'Estado'
    from tb_beneficiario as b
    join estado_civil as ec on b.cd_estado_civil = ec.cd_estado_civil
    where ec.nm_estado = estadocivil;
end $
delimiter ;

drop procedure spBeneficiarios_Estado_Civil;

-- Mostra os Benefícios concedidos a um beneficiário por meio do cd_beneficiario

delimiter $
create procedure spBeneficios_Beneficiario (in beneficiario int)
begin
    select b.nm_beneficiario as 'Beneficiário', be.nm_beneficio as 'Benefício', bb.dt_beneficio as 'Data_Início_Benefício'
    from tb_beneficiarioBE as bb
    join tb_beneficio as be on bb.cd_beneficio = be.cd_beneficio
    join tb_beneficiario as b on bb.cd_beneficiario = b.cd_beneficiario
    where b.cd_beneficiario = beneficiario;
end $
delimiter ;

drop procedure spBeneficios_Beneficiario;

-- Mostra os beneficiários que tiveram vulnerabilidade registrada em uma triagem

delimiter $
create procedure spTriagem_Vulnerabilidade (in vulnerabilidade varchar(45))
begin
    select b.nm_beneficiario as 'Beneficiário', t.dt_triagem as 'Data_Triagem', v.nm_vulnerabilidade as 'Vulnerabilidade', t.ds_vulnerabilidade as 'Descrição_Vulnerabilidade'
    from tb_triagem as t
    join tb_vulnerabilidade as v on t.cd_vulnerabilidade = v.cd_vulnerabilidade
    join tb_beneficiario as b on t.cd_beneficiario = b.cd_beneficiario
    where v.nm_vulnerabilidade = vulnerabilidade;
end $
delimiter ;

drop procedure spTriagem_Vulnerabilidade;