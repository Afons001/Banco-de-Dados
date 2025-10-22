create database db_ong;
use db_ong;

create table tb_uf
(
sg_uf char(2),
nm_uf varchar(45),
constraint pk_uf
	primary key(sg_uf)
);

create table tb_cidade
(
cd_cidade int not null,
nm_cidade varchar(50),
sg_uf char(2),
constraint pk_cidade
	primary key(cd_cidade),
constraint fk_cidade_uf
	foreign key(sg_uf)
		references tb_uf(sg_uf)
);

create table tb_bairro
(
cd_bairro int not null,
nm_bairro varchar(50),
cd_cidade int,
constraint pk_bairro
	primary key(cd_bairro),
constraint fk_bairro_cidade
	foreign key(cd_cidade)
		references tb_cidade(cd_cidade)
);

create table tb_genero
(
cd_genero int not null,
nm_genero varchar(45),
constraint pk_genero
	primary key (cd_genero)
);

create table estado_civil
(
cd_estado_civil int not null,
nm_estado varchar(45),
constraint pk_estado_civil
	primary key(cd_estado_civil)
);

create table tb_beneficio
(
cd_beneficio int not null,
nm_beneficio varchar(45),
constraint pk_beneficio
	primary key(cd_beneficio)
);

create table tb_curso
(
cd_curso int not null,
nm_curso varchar(45),
ds_curso text,
constraint pk_curso
	primary key(cd_curso)
);

create table tb_vulnerabilidade
(
cd_vulnerabilidade int not null,
nm_vulnerabilidade varchar(45),
constraint pk_vulnerabilidade
	primary key(cd_vulnerabilidade)
);

create table tipo_dependente
(
cd_tipo int not null,
nm_tipo varchar(45),
constraint pk_tipo
	primary key(cd_tipo)
);

create table tb_beneficiario
(
cd_beneficiario int not null,
nm_beneficiario varchar(45),
dt_nascimento date,
cd_rg varchar(11),
cd_cpf char(11),
nm_endereco varchar(80),
cd_cep char(8),
nm_complemento varchar(80),
qt_moradores varchar(45),
nm_profissao varchar(45),
ic_trabalho char(1),
dt_primeiro_contato date,
cd_genero int,
cd_estado_civil int,
cd_bairro int,
constraint pk_beneficiario
	primary key(cd_beneficiario),
constraint fk_beneficiario_genero
	foreign key(cd_genero)
		references tb_genero(cd_genero),
constraint fk_beneficiario_estado_civil
	foreign key(cd_estado_civil)
		references estado_civil(cd_estado_civil),
constraint fk_beneficiario_bairro
	foreign key(cd_bairro)
		references tb_bairro(cd_bairro)
);

create table tb_dependente
(
cd_dependente int not null,
nm_dependente varchar(100),
dt_nascimento date,
nm_profissao varchar(45),
cd_beneficiario int,
cd_tipo int,
constraint pk_dependente
	primary key(cd_dependente),
constraint fk_dependente_beneficiario
		foreign key(cd_beneficiario)
			references tb_beneficiario(cd_beneficiario),
constraint fk_dependente_tipo
	foreign key(cd_tipo)
		references tipo_dependente(cd_tipo)
);

create table tb_contato
(
cd_contato int not null,
cd_telefone char(11),
nm_email varchar(100),
cd_beneficiario int,
constraint pk_contato
	primary key(cd_contato),
constraint fk_contato_beneficiario
	foreign key(cd_beneficiario)
		references tb_beneficiario(cd_beneficiario)
);

create table tb_triagem
(
cd_triagem int not null,
dt_triagem date,
ds_vulnerabilidade text,
ic_vulnerabilidade char(2),
cd_beneficiario int,
cd_dependente int,
cd_vulnerabilidade int,
constraint pk_triagem
	primary key(cd_triagem),
constraint fk_triagem_beneficiario
	foreign key(cd_beneficiario)
		references tb_beneficiario(cd_beneficiario),
constraint fk_triagem_dependente
	foreign key(cd_dependente)
		references tb_dependente(cd_dependente),
constraint fk_triagem_vulnerabilidade
	foreign key(cd_vulnerabilidade)
		references tb_vulnerabilidade(cd_vulnerabilidade)
);

create table tb_beneficiarioBE
(
cd_beneficiario int,
cd_beneficio int,
dt_beneficio date,
constraint fk_beneficiarioBE_beneficiario
	foreign key(cd_beneficiario)
		references tb_beneficiario(cd_beneficiario),
constraint fk_beneficiarioBE_beneficio
	foreign key(cd_beneficio)
		references tb_beneficio(cd_beneficio)
);

create table tb_beneficiarioC
(
cd_beneficiario int,
cd_curso int,
nm_mes varchar(20),
aa_curso year,
constraint fk_beneficiarioC_beneficiario
	foreign key(cd_beneficiario)
		references tb_beneficiario(cd_beneficiario),
constraint fk_beneficiarioC_curso
	foreign key(cd_curso)
		references tb_curso(cd_curso)
);