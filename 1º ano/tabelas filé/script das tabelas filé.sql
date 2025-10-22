create database db_registro_alugueis;
use db_registro_alugueis;
show tables;

create table tb_cliente
(
cd_cliente int not null,
cd_cpf char(11),
nm_cliente varchar (100),
cd_conta varchar (20),
cd_telefone varchar (20),
nm_cidade varchar (100),
constraint pk_cliente
	PRIMARY KEY (cd_cliente)
);

create table tb_carro
(
cd_carro int not null,
cd_numero_chassi varchar (30),
nm_modelo varchar(50),
nm_cor varchar (30),
aa_carro year,
vl_carro double,
constraint pk_carro
	primary key (cd_carro)
);

drop table tb_carro;

create table tb_aluguel
(
cd_cliente int,
cd_carro int,
dt_entrada date,
dt_saida date,
vl_aluguel double,
constraint fk_aluguel_cliente
	foreign key (cd_cliente)
		references tb_cliente (cd_cliente),
constraint fk_aluguel_carro
	foreign key (cd_carro)
		references tb_carro(cd_carro)
);

desc table tb_cliente;
desc table tb_carro;
desc table tb_aluguel; 