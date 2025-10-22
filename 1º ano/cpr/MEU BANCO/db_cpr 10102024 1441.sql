use db_cpr1i3;
show tables;

create table tb_uf
(
sg_uf char (2) not null,
nm_uf varchar(30),
constraint pk_uf
	primary key (sg_uf)
);
drop table tb_uf;
create table tb_cidade
(
cd_cidade int not null,
nm_cidade varchar(40),
sg_uf char(2),
constraint pk_cidade
	primary key (cd_cidade),
constraint fk_cidade_uf
	foreign key (sg_uf)
		references tb_uf(sg_uf)
);
drop table tb_cidade;
Insert Into tb_uf Values
('AC','Acre'),  
('AL','Alagoas'),
('AM','Amazonas'),
('AP','Amapá'),
('BA','Bahia'),
('CE','Ceará'),
('DF','Distrito Federal'),
('ES','Espírito Santo'),
('GO','Goiás'),
('MA','Maranhão'),
('MG','Minas Gerais'),
('MS','Mato Grosso do Sul'),
('MT','Mato Grosso'),
('PA','Pará'),
('PB','Paraíba'),
('PE','Pernambuco'),
('PI','Piauí'),
('PR','Paraná'),
('RJ','Rio de Janeiro'),
('RN','Rio Grande do Norte'),
('RO','Rondônia'),
('RR','Roraima'),
('RS','Rio Grande do Sul'),
('SC','Santa Catarina'),
('SE','Sergipe'),
('SP','São Paulo'),
('TO','Tocantins');
 
insert into tb_cidade VALUES
(101,'São Paulo','SP'),
(102,'Belo Horizonte','MG'),
(103,'Florianopolis','SC'),
(104,'Londrina','PR'),
(105,'Rio de Janeiro','RJ'),
(106,'Niteroi','RJ'),
(107,'Curitiba','PR'),
(108,'Salvador','BA'),
(109,'Uberaba','MG'),
(110,'Brasilia','DF');

desc tb_revendedor;

select  * from tb_cliente;

alter table tb_cliente add
	cd_cidade int;
    
alter table tb_cliente add
	constraint fk_cliente_cidade
		foreign key (cd_cidade)
			references tb_cidade(cd_cidade);
            
update tb_cliente set cd_cidade=106 where cd_cliente=666;
update tb_cliente set cd_cidade = 106 where cd_cliente = 720;
update tb_cliente set cd_cidade = 101 where cd_cliente = 870;
update tb_cliente set cd_cidade = 107 where cd_cliente = 110; 
update tb_cliente set cd_cidade = 102 where cd_cliente = 222;
update tb_cliente set cd_cidade = 101 where cd_cliente = 830;
update tb_cliente set cd_cidade = 105 where cd_cliente = 103;
update tb_cliente set cd_cidade = 105 where cd_cliente = 410;
update tb_cliente set cd_cidade = 101 where cd_cliente = 201;
update tb_cliente set cd_cidade = 101 where cd_cliente = 157;
update tb_cliente set cd_cidade = 101 where cd_cliente = 830;
update tb_cliente set cd_cidade = 105 where cd_cliente = 103;
update tb_cliente set cd_cidade = 105 where cd_cliente = 410;
update tb_cliente set  cd_cidade = 101 where cd_cliente = 201;
update tb_cliente set cd_cidade = 104 where cd_cidade = 157;
update tb_cliente set cd_cidade = 103 where cd_cliente = 180;
update tb_cliente set cd_cidade = 106 where cd_cliente = 260;
update tb_cliente set cd_cidade = 106 where cd_cliente = 290;
update tb_cliente set cd_cidade = 109 where cd_cliente = 390;
update tb_cliente set cd_cidade = 110 where cd_cliente = 234;
update tb_cliente set cd_cidade = 108 where cd_cliente = 130;

select  * from tb_cliente;

alter table tb_revendedor add
	cd_cpf char(11);
    
alter table tb_revendedor add
	vl_salario decimal(9,2);
    
select  * from tb_revendedor;

update tb_revendedor set cd_cpf = '12345678989', vl_salario = 4556.89 where cd_revendedor = 011;
update tb_revendedor set cd_cpf = '98765432134', vl_salario = 5674.34 where cd_revendedor = 240;
update tb_revendedor set cd_cpf = '98543213476', vl_salario = 1675.14 where cd_revendedor = 720;
update tb_revendedor set cd_cpf = '349875654321', vl_salario = 1124.34 where cd_revendedor = 213;
update tb_revendedor set cd_cpf = '87634932154', vl_salario = 4324.19 where cd_revendedor = 101;
update tb_revendedor set  cd_cpf = '15487634932', vl_salario = 2724.20 where cd_revendedor = 310;
update tb_revendedor set cd_cpf = '63415932487', vl_salario = 3241.25 where cd_revendedor = 250;

select  * from tb_cliente;

select nm_cliente, cd_cpf from tb_cliente;
 
select nm_cliente as 'Nome do Cliente' , cd_cpf as CPF from tb_cliente;
 
/*  Clausula where
= -> igual
> -> maior
< -> menor
>= -> maior ou igual
<= -> menor ou igual
<> -> diferente
*/
 
select nm_cliente Nome, cd_cpf CPF
	from tb_cliente
		where cd_cliente = 201;
select nm_cliente, cd_cpf
	from tb_cliente
		where nm_cliente - 'Jose Henrique';
select nm_produto, vl_produto
	from tb_produto
		where vl_produto < 10;
select * from tb_cliente where cd_cidade is null;
 
select nm_cliente, cd_cpf, cd_cep
	from tb_cliente
		where cd_cep >= '300000000'
			and cd_cep <= '399999999';
select nm_produto, sg_unidade, vl_produto
	from tb_produto
		where vl_produto >= 10
			or sg_unidade = 'g';
 
-- Operador 
-- between
 
select nm_produto, sg_unidade, vl_produto
	from tb_produto
		where vl_produto between 10 and 20;
 
select nm_produto, sg_unidade, vl_produto
	from tb_produto
		where vl_produto not between 10 and 20;
-- in -> lista
 
select nm_produto, sg_unidade, vl_produto
	from tb_produto
		where sg_unidade not in ('kg','l','m');
        select nm_produto, sg_unidade, vl_produto
	from tb_produto
		where sg_unidade in ('kg','l','m');
-- like (string
 
select * from tb_cliente where nm_cliente like 'j%';
select * from tb_cliente where nm_cliente like '%u%';
select * from tb_cliente where nm_cliente like '___l%';
 
-- Clausula de ordenação
 
select * from tb_cliente;
select * from tb_cliente order by nm_cliente asc;
select * from tb_cliente order by nm_cliente desc;
select * from tb_cliente order by nm_cliente;
select * from tb_cliente order by 3; /* numero da coluna*/

select 58*(85-(45+1236))/125;
select cos(0.5);
select sin(0.5);
select degrees(sin(0.5));
select sqrt(25);
select mod(5,2);
select pi()+0.00000000000000000000000000000000000000;
select bin(16545145444152643);
select hex(5463436546357868794154678964);

select * from tb_produto;

select nm_produto as 'Nome do Produto', concat('R$ ', vl_produto) as 'Valor Atual', concat('R$ ',format(vl_produto *1.25,2)) as 'Valor Estimado'
	from tb_produto
		where sg_unidade in ('g','kg');
        
select datediff(curdate(), '2009-06-08');
select datediff(curdate(), '2009-06-08')/365;
select datediff(curdate(), '2009-06-08')/7;

select dt_pedido, datediff(curdate(), dt_pedido) as Dias,
datediff(curdate(), dt_pedido) / 7 as semanas,
datediff(curdate(), dt_pedido) / 30 as meses,
day(dt_pedido) as Dia, month(dt_pedido) as mes, year(dt_pedido) as ano,
monthname(dt_pedido) as 'Nome mes', dayname(dt_pedido) as 'Nome dia', yearweek(dt_pedido), 
dayofweek(dt_pedido) as 'Dia da semana'
	from tb_pedido;
    
select dt_pedido, dt_pedido + interval '365' day 
	from tb_pedido;
    
select dt_pedido, dt_pedido + interval '365' month 
	from tb_pedido;