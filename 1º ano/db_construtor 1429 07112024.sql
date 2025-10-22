create database db_construtor;
use db_construtor;
show tables;

create table tb_construtor
(
cd_construtor int not null,
nm_construtor varchar(45),
cd_telefone int,
constraint pk_construtor
	primary key (cd_construtor)
);

create table tb_servico
(
cd_servico int not null,
nm_servico varchar(45),
dt_inico date,
dt_fim date,
constraint pk_servico
	primary key (cd_servico)
);

create table tb_material
(
cd_material int not null,
nm_material varchar(50),
vl_material double,
cd_servico int,
constraint pk_material
	primary key(cd_material),
constraint fk_material_servico
	foreign key(cd_servico)
		references tb_servico(cd_servico)
);

create table tb_obra
(
cd_obra int not null,
vl_total_obra double,
cd_construtor int,
constraint pk_obra
	primary key(cd_obra),
constraint fk_obra_construtor
	foreign key(cd_construtor)
		references tb_construtor(cd_construtor)
);

create table tb_profissional
(
cd_profissional int not null,
nm_profissional varchar(50),
nm_especialidade varchar(30),
vl_salario double,
cd_telefone int,
cd_construtor int,
constraint pk_profissional
	primary key (cd_profissional),
constraint fk_profissional_construtor
	foreign key (cd_construtor)
		references tb_construtor(cd_construtor)
);

drop table tb_profissional;

create table tb_tarefas
(
cd_profissional int,
cd_servico int,
constraint fk_tarefas_profisional
	foreign key (cd_profissional)
		references tb_profissional(cd_profissional),
constraint fk_tarefas_servico
	foreign key (cd_servico)
		references tb_servico(cd_servico)
);