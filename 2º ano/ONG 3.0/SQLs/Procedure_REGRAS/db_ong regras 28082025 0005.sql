/* Procedure 1 - Cadastrar Beneficiário
   Esta procedure insere um novo beneficiário na base, garantindo que 
   ele tenha pelo menos 16 anos. Essa regra existe porque, em ONGs, 
   geralmente o cadastro oficial é feito no nome do responsável da família.
*/
delimiter $
create procedure spCadastrar_Beneficiario (in nome varchar(100), in cpf varchar(15), in idade int, in bairro int)
begin
    if idade >= 16 then
        insert into tb_beneficiario (nm_beneficiario, cd_cpf, idade, cd_bairro)
        values (nome, cpf, idade, bairro);
    else
        select 'Erro: Beneficiário deve ter pelo menos 16 anos.' as Mensagem;
    end if;
end $
delimiter ;

/* Procedure 2 - Registrar Triagem
   Esta procedure registra uma triagem social de um beneficiário, mas 
   impede que mais de uma triagem seja feita para o mesmo beneficiário 
   no mesmo ano. Assim a ONG garante que os dados sociais são 
   atualizados apenas uma vez ao ano.
*/
delimiter $
create procedure spRegistrar_Triagem (in idBeneficiario int, in ano int, in vulnerabilidade varchar(100))
begin
    if not exists (select 1 from tb_triagem where cd_beneficiario = idBeneficiario and ano_triagem = ano) then
        insert into tb_triagem (cd_beneficiario, ano_triagem, ds_vulnerabilidade)
        values (idBeneficiario, ano, vulnerabilidade);
    else
        select 'Erro: Já existe triagem registrada para este beneficiário neste ano.' as Mensagem;
    end if;
end $
delimiter ;

/* Procedure 3 - Conceder Benefício
   Esta procedure concede um benefício (ex: cesta básica, bolsa, etc.) 
   apenas para beneficiários que possuam triagem registrada indicando 
   vulnerabilidade. Dessa forma, a ONG garante que os recursos são 
   entregues apenas a quem realmente precisa.
*/
delimiter $
create procedure spConceder_Beneficio (in idBeneficiario int, in beneficio varchar(100))
begin
    if exists (select 1 from tb_triagem where cd_beneficiario = idBeneficiario) then
        insert into tb_beneficio (cd_beneficiario, ds_beneficio, dt_concessao)
        values (idBeneficiario, beneficio, current_date());
    else
        select 'Erro: Beneficiário não possui triagem registrada. Benefício não concedido.' as Mensagem;
    end if;
end $
delimiter ;

/* Procedure 4 - Cadastrar Dependente
   Esta procedure cadastra um dependente para um beneficiário, mas 
   valida se o tipo de dependente (ex: filho, cônjuge, avô) existe na 
   tabela de tipos permitidos. Assim evita erros de digitação e mantém 
   a padronização dos cadastros.
*/
delimiter $
create procedure spCadastrar_Dependente (in idBeneficiario int, in nome varchar(100), in tipo int)
begin
    if exists (select 1 from tipo_dependente where cd_tipo = tipo) then
        insert into tb_dependente (cd_beneficiario, nm_dependente, cd_tipo)
        values (idBeneficiario, nome, tipo);
    else
        select 'Erro: Tipo de dependente inválido.' as Mensagem;
    end if;
end $
delimiter ;

/* Procedure 5 - Relatório de Vulnerabilidade por Bairro
   Esta procedure gera um relatório mostrando a quantidade de beneficiários 
   em situação de vulnerabilidade por bairro. Esse tipo de relatório é 
   essencial para a ONG identificar quais regiões precisam de mais apoio 
   e justificar projetos sociais.
*/
delimiter $
create procedure spRelatorio_Vulnerabilidade_Bairro ()
begin
    select ba.nm_bairro as Bairro, count(distinct b.cd_beneficiario) as Qtd_Beneficiarios
    from tb_beneficiario b
    join tb_bairro ba on b.cd_bairro = ba.cd_bairro
    join tb_triagem t on b.cd_beneficiario = t.cd_beneficiario
    group by ba.nm_bairro
    order by Qtd_Beneficiarios desc;
end $
delimiter ;