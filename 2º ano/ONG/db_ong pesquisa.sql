use db_ong;

select  b.cd_beneficiario,  b.nm_beneficiario, b.dt_nascimento,  b.nm_profissao, b.ic_trabalho, e.nm_estado, g.nm_genero, br.nm_bairro, c.nm_cidade, u.nm_uf
from tb_beneficiario as b
left join estado_civil e on b.cd_estado_civil = e.cd_estado_civil
left join tb_genero g on b.cd_genero = g.cd_genero
left join tb_bairro as br on b.cd_bairro = br.cd_bairro
left join tb_cidade c on br.cd_cidade = c.cd_cidade
left join tb_uf u on c.sg_uf = u.sg_uf;