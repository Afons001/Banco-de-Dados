show databases; -- Comando exibe as bases de dados do gerenciador
create database db_cpr;
show tables;
use db_cpr;
show tables;
create table tb_comissao
(sg_comissao char(1) not null,  
ds_comissao varchar(50),
constraint pk_comissao 
	primary key(sg_comissao));
    
show table status;
desc tb_comissao;