/*Procedure 1
Essa procedure permite a manipulação dos beneficiários, podendo selecionar os que deseja mudar algo através do create, selecionar o que vai mudar de cada um através do read, modificar certas informações com o update, e por fim deletar com o delete.
Colocando as respectivas letras (C,R,U,D) voce pode manipular com vontade oque deseja*/
drop procedure spCrudBeneficiario;
delimiter $
create procedure spCrudBeneficiario (
    in p_acao char(1),
    in p_cd_beneficiario int,
    in p_nm_beneficiario varchar(45),
    in p_dt_nascimento date,
    in p_cd_rg varchar(11),
    in p_cd_cpf char(11),
    in p_nm_endereco varchar(80),
    in p_cd_cep char(8),
    in p_nm_complemento varchar(80),
    in p_qt_moradores varchar(45),
    in p_nm_profissao varchar(45),
    in p_ic_trabalho char(1),
    in p_dt_primeiro_contato date,
    in p_cd_genero int,
    in p_cd_estado_civil int,
    in p_cd_bairro int
)
begin
    -- create
    if p_acao = 'c' then
        insert into tb_beneficiario (			
            cd_beneficiario, nm_beneficiario, dt_nascimento, cd_rg, cd_cpf, nm_endereco, cd_cep,
            nm_complemento, qt_moradores, nm_profissao, ic_trabalho,
            dt_primeiro_contato, cd_genero, cd_estado_civil, cd_bairro
        ) values (
            p_cd_beneficiario, p_nm_beneficiario, p_dt_nascimento, p_cd_rg, p_cd_cpf, p_nm_endereco,
            p_cd_cep, p_nm_complemento, p_qt_moradores, p_nm_profissao,
            p_ic_trabalho, curdate(), p_cd_genero, p_cd_estado_civil, p_cd_bairro
        );
    end if;

    -- read
    if p_acao = 'r' then
        if p_cd_beneficiario is null then
            select * from tb_beneficiario;
        else
            select * from tb_beneficiario where cd_beneficiario = p_cd_beneficiario;
        end if;
    end if;

    -- update
    if p_acao = 'u' then
        update tb_beneficiario
        set nm_beneficiario = p_nm_beneficiario,
            dt_nascimento = p_dt_nascimento,
            cd_rg = p_cd_rg,
            cd_cpf = p_cd_cpf,
            nm_endereco = p_nm_endereco,
            cd_cep = p_cd_cep,
            nm_complemento = p_nm_complemento,
            qt_moradores = p_qt_moradores,
            nm_profissao = p_nm_profissao,
            ic_trabalho = p_ic_trabalho,
            cd_genero = p_cd_genero,
            cd_estado_civil = p_cd_estado_civil,
            cd_bairro = p_cd_bairro
        where cd_beneficiario = p_cd_beneficiario;
    end if;

    -- delete
    if p_acao = 'd' then
        delete from tb_beneficiario
        where cd_beneficiario = p_cd_beneficiario;
    end if;
end $
delimiter ;

/*Procedure 2
Com essa procedure, você pode manipular os contatos de cada beneficiário usando o mesmo método da procedure 1.*/

delimiter $
create procedure spCrudContato (
    in p_acao char(1),
    in p_cd_contato int,
    in p_cd_telefone char(11),
    in p_nm_email varchar(100),
    in p_cd_beneficiario int
)
begin
    -- create
    if p_acao = 'c' then
        insert into tb_contato (cd_contato, cd_telefone, nm_email, cd_beneficiario)
        values (p_cd_contato, p_cd_telefone, p_nm_email, p_cd_beneficiario);
    end if;

    -- read
    if p_acao = 'r' then
        if p_cd_contato is null then
            select * from tb_contato;
        else
            select * from tb_contato where cd_contato = p_cd_contato;
        end if;
    end if;

    -- update
    if p_acao = 'u' then
        update tb_contato
        set cd_telefone = p_cd_telefone,
            nm_email = p_nm_email,
            cd_beneficiario = p_cd_beneficiario
        where cd_contato = p_cd_contato;
    end if;

    -- delete
    if p_acao = 'd' then
        delete from tb_contato
        where cd_contato = p_cd_contato;
    end if;
end $
delimiter ;

/*Procedure 3
Nessa procedure você poderá manipular os cursos dos beneficiários em geral, utilizando o mesmo método das procedures anteriores
*/

delimiter $
create procedure spCrudBeneficiarioCurso (
    in p_acao char(1),
    in p_cd_beneficiario int,
    in p_cd_curso int,
    in p_nm_meses varchar(20),
    in p_aa_curso year
)
begin
    -- create
    if p_acao = 'c' then
        insert into tb_beneficiarioC (cd_beneficiario, cd_curso, nm_mes, aa_curso)
        values (p_cd_beneficiario, p_cd_curso, p_nm_meses, p_aa_curso);
    end if;

    -- read
    if p_acao = 'r' then
        if p_cd_beneficiario is null then
            select bc.cd_beneficiario, bc.cd_curso, bc.nm_mes, bc.aa_curso, c.nm_curso
            from tb_beneficiarioC as bc
            inner join tb_curso as c on bc.cd_curso = c.cd_curso;
        else
            select bc.cd_beneficiario, bc.cd_curso, bc.nm_mes, bc.aa_curso, c.nm_curso
            from tb_beneficiarioC as bc
            inner join tb_curso as c on bc.cd_curso = c.cd_curso
            where bc.cd_beneficiario = p_cd_beneficiario;
        end if;
    end if;

    -- update
    if p_acao = 'u' then
        update tb_beneficiarioC
        set nm_mes = p_nm_meses,
            aa_curso = p_aa_curso
        where cd_beneficiario = p_cd_beneficiario
          and cd_curso = p_cd_curso;
    end if;

    -- delete
    if p_acao = 'd' then
        delete from tb_beneficiarioC
        where cd_beneficiario = p_cd_beneficiario
          and cd_curso = p_cd_curso;
    end if;
end $
delimiter ;

drop procedure spCrudBeneficiarioCurso;