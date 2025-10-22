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

drop procedure spPobrescomfilhos;