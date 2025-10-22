use db_ong;

-- Views das Consultas com 4 ou mais junções

-- Responsável por mostrar dados detalhados sobre o curso, junto com os beneficiários que fazem cada um deles

create view vwCurso(Código_Beneficiário, Nome, Gênero, Ano_Início_Curso, Mês_Início_Curso, Nome_Curso, Descrição_Curso)as
select b.cd_beneficiario, b.nm_beneficiario, g.nm_genero, bc.aa_curso, bc.nm_mes, cu.nm_curso, cu.ds_curso
	from tb_genero as g join tb_beneficiario as b
		on g.cd_genero = b.cd_genero
			join tb_beneficiarioc as bc
				on bc.cd_beneficiario = b.cd_beneficiario
					join tb_curso as cu
						on bc.cd_curso = cu.cd_curso
							where cu.nm_curso in ('Design de Sobrancelhas', 'Barbeiro', 'Informática Básica', 'Eletricista Residencial')
								order by b.nm_beneficiario;
                                
select * from vwcurso;

-- Responsável por mostrar os benefícios que cada beneficiário tem, juntamente com suas infromações de contato, além de mostrar a data em que o beneficiário começou a receber tal benefício
create view vwbeneficio(Código_Beneficiario, Beneficiario, CPF_Beneficiario, Telefone, Email, Beneficio, Data_Ínicio_Benefício) as
select b.cd_beneficiario, b.nm_beneficiario, b.cd_cpf, c.cd_telefone, c.nm_email, be.nm_beneficio, bb.dt_beneficio
	from tb_beneficio as be join tb_beneficiariobe as bb
		on be.cd_beneficio = bb.cd_beneficio
			join tb_beneficiario as b
				on b.cd_beneficiario = bb.cd_beneficiario
					join tb_contato as c
						on c.cd_beneficiario = b.cd_beneficiario
							order by be.nm_beneficio;
                            
select * from vwbeneficio;

-- Responsável por mostrar qual é a vulnerabilidade de cada beneficiário, juntamente com o gênero do mesmo. Além de mostrar uma breve descrição da vulnerabilidade enfrentada pelo beneficiário
create view vwvulnerabilidade(Código_Beneficiario, Beneficiario, CPF_Beneficiario, Gênero, Vulnerabilidade, Descrição_Vulnerabilidade) as                
select b.cd_beneficiario, b.nm_beneficiario, b.cd_cpf, nm_genero, nm_vulnerabilidade, ds_vulnerabilidade
	from tb_vulnerabilidade as v join tb_triagem as t
		on v.cd_vulnerabilidade = t.cd_vulnerabilidade
			join tb_beneficiario as b
				on b.cd_beneficiario = t.cd_beneficiario
					join tb_genero as g
						on b.cd_genero = g.cd_genero
							order by cd_beneficiario;
                            
select * from vwvulnerabilidade;

-- _____________________________________________________________________________________________________________________________________________________
                            
-- Views das Consultas com Subconsultas

-- Responsável por mostrar apenas os beneficiários que fizeram sua triagem durante o ano de 2024 e em anos posteriores                         
create view vwtriagem2024(Código_Beneficiario, Beneficiario, CPF_Beneficiario, Data_Nascimento) as
select cd_beneficiario, nm_beneficiario, cd_cpf, dt_nascimento
	from tb_beneficiario 
		where cd_beneficiario in (
			select cd_beneficiario
			from tb_triagem 
			where year(dt_triagem) >= 2024);

select * from vwtriagem2024;

-- Responsável por mostrar quais beneficiarios tem o benefício Cesta Básica
create view vwcestabasica(Código_Beneficiario, Beneficiario, CPF_Beneficiario) as
select cd_beneficiario, nm_beneficiario, cd_cpf
	from tb_beneficiario
		where cd_beneficiario in (
			select cd_beneficiario
			from tb_beneficiariobe
			where cd_beneficio = (
				select cd_beneficio
				from tb_beneficio
				where nm_beneficio = 'Cesta Básica'));

select * from vwcestabasica;

-- _____________________________________________________________________________________________________________________________________________________

-- Views das Consultas Mistas

-- Responsável por mostrar detalhadamente as informações de cada beneficiário, juntamente das informações da sua localização e do seu curso
create view vw_beneficiario_detalhados as 
select  b.cd_beneficiario,  b.nm_beneficiario, b.dt_nascimento,  b.nm_profissao, b.ic_trabalho, e.nm_estado, g.nm_genero, br.nm_bairro, c.nm_cidade, u.nm_uf,
(select cso.nm_curso 
from tb_beneficiarioc as bc
join tb_curso as cso on bc.cd_curso = cso.cd_curso
where bc.cd_beneficiario = b.cd_beneficiario) as 'Nome do Curso',

(select cso.ds_curso 
from tb_beneficiarioc as bc
join tb_curso as cso on bc.cd_curso = cso.cd_curso
where bc.cd_beneficiario = b.cd_beneficiario) as 'Descrição do curso'


from tb_beneficiario as b
left join estado_civil e on b.cd_estado_civil = e.cd_estado_civil
left join tb_genero g on b.cd_genero = g.cd_genero
left join tb_bairro as br on b.cd_bairro = br.cd_bairro
left join tb_cidade c on br.cd_cidade = c.cd_cidade
left join tb_uf u on c.sg_uf = u.sg_uf;

select * from vw_beneficiario_detalhados;

create view vw_bairros_vulneraveis as
select br.nm_bairro, cid.nm_cidade, u.sg_uf, u.nm_uf,
(select count(*)
from tb_beneficiario as bc
where bc.cd_bairro = br.cd_bairro) as  'Quantidade de Beneficiários',
 (select count(*)
	from tb_vulnerabilidade as vr
		join tb_triagem as tr on tr.cd_vulnerabilidade = vr.cd_vulnerabilidade 
			join tb_beneficiario as bc on bc.cd_beneficiario = tr.cd_beneficiario
				where bc.cd_bairro = br.cd_bairro) as 'Ìndice de Vulnerabilidade'

from tb_bairro as br
left join  tb_cidade as cid on cid.cd_cidade = br.cd_cidade
left join tb_uf u on u.sg_uf = cid.sg_uf;


select * from vw_bairros_vulneraveis;

-- Responsável por mostrar a quantidade de dependentes que cada beneficiário tem, juntamente com suas informações do beneficiario e o bairro onde mora
create view vwqtd_dependentes(Código_Beneficiário, Beneficiário, CPF, Bairro, QTD_Dependentes) as
select b.cd_beneficiario, b.nm_beneficiario, b.cd_cpf, br.nm_bairro,
  (
    select count(*)
    from tb_dependente as d
    where d.cd_beneficiario = b.cd_beneficiario
  ) as 'qtd_dependentes'
from tb_beneficiario as b
	join tb_bairro as br 
		on b.cd_bairro = br.cd_bairro;
        
select * from vwqtd_dependentes;




