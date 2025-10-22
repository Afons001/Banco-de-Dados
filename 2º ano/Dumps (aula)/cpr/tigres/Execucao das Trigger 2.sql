show tables;

set sql_safe_updates = 0;

create table audirevend (
usuario varchar(70),
acao varchar(15),
data_acao date,
hora_acao time,
codigo int);

select * from tb_revendedor;

insert into tb_revendedor value
(666, 'Lucifer Morningstar', 'D', '66666666666', 6666.66);

select * from audirevend;

create table audiSal(
usuario varchar(70),
data_auditoria date,
hora_auditoria time,
codigo int,
salario_atual decimal(10,2),
salario_novo decimal(10,2)
);

update tb_revendedor
set vl_salario = '2160.93'
where cd_revendedor = 11;

update tb_revendedor
set vl_salario = vl_salario * 1.50
where cd_revendedor = 720;

select * from audiSal;