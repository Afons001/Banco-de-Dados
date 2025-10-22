create database db_clinicr;
use db_clinicr;

create table tb_convenio
(
cd_convenio int not null,
nm_convenio varchar(45),
	constraint pk_convenio
		primary key (cd_convenio));
        
create table tb_exame
(
cd_exame int not null,
nm_exame varchar(45),
	constraint pk_exame
		primary key (cd_exame));
        
create table tb_estado_civil
(
cd_estado_civil int not null,
nm_estado_civil varchar(45),
	constraint pk_estado_civil
		primary key (cd_estado_civil));
        
create table tb_uf
(
cd_uf int not null,
nm_uf char(2),
	constraint pk_uf
		primary key (cd_uf));
        
create table tb_medico
(
cd_medico int not null,
nm_medico varchar(45),
cd_crm char(7),
	constraint pk_medico
		primary key (cd_medico));
        
create table tb_cidade
(
cd_cidade int not null,
nm_cidade varchar(45),
cd_uf int,
	constraint pk_cidade
		primary key (cd_cidade),
	constraint fk_uf
		foreign key (cd_uf)
			references tb_uf(cd_uf));
            
create table tb_bairro
(
cd_bairro int not null,
nm_bairro varchar (45),
cd_cidade int,
	constraint pk_bairro
		primary key (cd_bairro),
	constraint fk_bairro_cidade
		foreign key (cd_cidade)
			references tb_cidade(cd_cidade));

create table tb_paciente
(
cd_paciente int not null,
nm_paciente varchar(80),
dt_nascimento  date,
ic_sexo char(1),
cd_rg varchar(11),
nm_endereco varchar (100),
cd_cep char(8),
cd_bairro int,
cd_convenio int,
cd_estado_civil int,
	constraint pk_paciente
		primary key (cd_paciente),
	constraint fk_paciente_bairro
		foreign key (cd_bairro)
			references tb_bairro(cd_bairro),
	constraint fk_paciente_convenio
		foreign key (cd_convenio)
			references tb_convenio(cd_convenio),
	constraint fk_paciente_estado_civil
		foreign key(cd_estado_civil)
			references tb_estado_civil(cd_estado_civil));

create table tb_paciente_exame
(
cd_paciente int,
cd_exame int,
dt_exame date,
ds_observacao text,
	constraint fk_paciente_exame_paciente
		foreign key (cd_paciente)
			references tb_paciente(cd_paciente),
	constraint fk_paciente_exame_exame
		foreign key (cd_exame)
			references tb_exame(cd_exame));
            
create table tb_consulta 
(
cd_paciente int,
dt_consulta date,
hr_consulta time,
cd_medico int,
nm_diagnostico varchar(45),
ds_observacao text,
	constraint fk_consulta_paciente
		foreign key (cd_paciente)
			references tb_paciente(cd_paciente),
	constraint fk_consulta_medico
		foreign key (cd_medico)
			references tb_medico(cd_medico));
            
drop table tb_paciente_exame;
drop table tb_bairro;
drop table tb_cidade;
drop table tb_paciente;
