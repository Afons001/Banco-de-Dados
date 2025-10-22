create database db_cadastro;
use db_cadastro;
show tables;

create table tb_uf
(
sg_uf char(2) not null,
nm_uf varchar(50),
constraint pk_uf
	primary key (sg_uf)
);

create table tb_estoque
(
cd_estoque int not null,
nm_estoque varchar(50),
constraint pk_estoque
	primary key (cd_estoque)
);

create table  tb_produto
(
cd_produto int not null,
nm_produto varchar(45),
vl_produto double, 
nm_categoria varchar(20),
cd_estoque int,
constraint pk_produto
	primary key (cd_produto),
constraint fk_produto_estoque
	foreign key (cd_estoque)
		references tb_estoque(cd_estoque)
);

create table tb_tipo_contato
(
cd_tipo int not null,
nm_tipo varchar(50),
constraint pk_tipo_contato
	primary key (cd_tipo)
);

drop table tb_cidade;

create table tb_cidade
(
cd_cidade int not null,
nm_cidade varchar(45),
sg_uf char(2),
constraint pk_cidade
	primary key (cd_cidade),
constraint fk_cidade_uf
	foreign key (sg_uf)
		references tb_uf(sg_uf)
);

create table tb_bairro
(
cd_bairro int not null,
nm_bairro varchar(45),
cd_cidade int,
constraint pk_bairro
	primary key (cd_bairro),
constraint fk_bairro_cidade
	foreign key (cd_cidade)
		references tb_cidade(cd_cidade)
);

show tables;
drop table tb_produto;

create table tb_cliente
(
cd_cliente int not null,
cd_cpf char(11),
nm_endereco varchar(50),
cd_cep char (8),
dt_nascimento date,
nm_cliente varchar(100),
cd_bairro int,
constraint pk_cliente
	primary key (cd_cliente),
constraint fk_cliente_bairro
foreign key (cd_bairro)
	references tb_bairro(cd_bairro)
);

create table tb_contato
(
cd_contato int not null,
cd_tipo int,
cd_cliente int,
cd_telefone varchar (45),
constraint pk_contato
	primary key (cd_contato),
constraint fk_contato_tipo
	foreign key (cd_tipo)
		references tb_tipo_contato(cd_tipo),
constraint fk_contato_cliente
	foreign key (cd_cliente)
		references tb_cliente(cd_cliente)
);

show tables;

create table tb_pedido
(
cd_pedido int not null,
vl_compra double,
cd_cliente int,
constraint pk_pedido
	primary key(cd_pedido),
constraint fk_pedido_cliente
	foreign key (cd_cliente)
		references tb_cliente(cd_cliente)
);

create table tb_item
(
cd_produto int,
cd_pedido int,
constraint fk_item_produto
	foreign key (cd_produto)
		references tb_produto(cd_produto),
constraint fk_item_pedido
	foreign key (cd_pedido)
		references tb_pedido(cd_pedido)
);

