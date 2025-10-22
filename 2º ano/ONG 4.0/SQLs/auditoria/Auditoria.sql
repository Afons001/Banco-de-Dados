-- Esta tabela de Auditoria serve para monitorar Inserts que ocorrem na tabela dos Beneficiarios, capturando o usuário que fez esta alteração
 create table audiBeneficiario
 (
 Usuario varchar(70),
 Beneficiario_Criado varchar(45),
 Tipo_Alteracao varchar(45),
 Data_Alteracao datetime
 );

select * from audiBeneficiario;
insert into tb_beneficiario (cd_beneficiario, nm_beneficiario, dt_nascimento,cd_rg, cd_cpf, nm_endereco, cd_cep, nm_complemento, qt_moradores, nm_profissao, ic_trabalho, dt_primeiro_contato, cd_genero, cd_estado_civil, cd_bairro) 
values (802, 'Afonso Cesar', '1990-08-15', '123456789', '98765432100', 'Rua das Palmeiras, 120', '12345678', 'Apto 202', '4', 'Confeiteiro', 'S', '2025-09-25', 1001, 1003, 330);

/* Esta tabela de auditoria serve para monitorar alterações de 
benefícios dos beneficiarios, capturando quem fez a alteração do beneficio e a data da ação */
create table audiBeneficios
(
Usuario varchar(70),
Beneficio_Anterior varchar(100),
Beneficio_Posterior varchar(100),
Beneficiario_Afetado varchar(100),
Data_Alteracao datetime
);

select * from audiBeneficios;
update tb_beneficiarioBE
	set cd_beneficio = 762
		where cd_beneficiario = 750;

-- Esta tabela de autitoria serve para monitorar a alterações de números de telefone dos beneficiários
create table audiContato
(
Usuario varchar(70),
Beneficiario varchar(100),
Telefone_Antigo char(11),
Telefone_Novo char(11),
Data_Alteracao datetime
);

select * from audiContato;
update tb_contato
	set cd_telefone = 13981203241
		where cd_beneficiario = 610;
        

-- Esta tabela de auditoria serve para monitorar alterações nos estados civis dos beneficiarios
create table audiEstadoCivil
(
Usuario varchar(70),
Beneficiario varchar(100),
CPF_Beneficiario char(11),
Estado_Civil_Antigo varchar(20),
Estado_Civil_Novo varchar (20),
Data_Alteracao datetime
);

select * from audiEstadoCivil;
update tb_beneficiario
	set cd_estado_civil = 1003
		where cd_beneficiario = 750;