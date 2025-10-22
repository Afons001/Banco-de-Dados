/* 
Afonso Cesar dos Santos 24086
Miguel Lima Santos 24195
*/

/*1*/
create view View_Detalhes_Rotas_Ativas(Nome_do_Motorista, placa_do_veiculo, cidade_de_origem, cidade_de_destino) as
	select M.nome_motorista, placa, id_cidade_origem, id_cidade_destino from
		Rotas as R join
			Veiculos as V join
            Motoristas as M where
			R.id_veiculo = V.id_veiculo
            and R.id_motorista = M.id_motorista
            and status_rota = 'Em Transito';

/*2*/
create view View_Faturamento_Por_Cliente(Frete_Total, cliente) as
	select sum(valor_frete*CRG.peso_kg), nome_razao_social from
		Rotas as R join
        ItensRota as IRS on IRS.id_rota = R.id_rota join
		Cargas as CRG on CRG.id_carga = IRS.id_carga join
		Clientes as C on C.id_cliente = CRG.id_cliente_rementente;

/*3*/
 create view View_Cargas_Por_Regiao_Destino(qt_carga , regiao) as
	select count(C.id_carga), E.regiao from  cargas as C
		join clientes as Cli on C.id_cliente_rementente = Cli.id_cliente
        join cidades as Ci on Cli.id_cidade = Ci.id_cidade
        join estados as E on Ci.id_estado = E.id_estado;

 /*4*/
create view View_Veiculos_Info_Completa(veiculo, tipo, capacidade) as
	select id_veiculo, nome_tipo, capacidade_kg from 
		Veiculos as V join
        TiposVeiculo as TV on V.id_tipo_veiculo = TV.id_tipo_veiculo;
        
 /*5*/
create view View_Historico_Manutencao_Veiculos(manutencao, data_da_manutencao, placa_do_carro, tipo_do_carro) as
	select id_manutencao, data_manutencao, placa, nome_tipo from Manutencoes as MT
		join veiculos as V on MT.id_veiculo = V.id_veiculo
        join TiposVeiculo as TV on V.id_tipo_veiculo = TV.id_tipo_veiculo;

/*6*/
create view View_Rotas_Atrasadas(rota, data) as
	select id_rota, data_chegada_real from Rotas
		where data_chegada_real > data_chegada_prevista
        and status_rota = 'Finalizada';

/*7*/
create view View_Performance_Motoristas(motorista, rotas_finalizadas, media_frete) as
	select nome_motorista, count(status_rota), avg(valor_frete) from Rotas as Rts
		join Motoristas as Mts on Rts.id_motorista = Mts.id_motorista
			where status_rota = 'Finalizada';
            
/*8*/
create view View_Cargas_Perigosas_Detalhes(Remetente, Destinatario, descricao, peso, necessita_refrigeracao) as
	select nome_razao_social, nome_razao_social, descricao, peso_kg, necessita_refrigeracao from Cargas as Crs
		join Clientes as C on Crs.id_cliente_rementente = C.id_cliente and Crs.id_cliente_destinatario = C.id_cliente
			where eh_perigosa = true;

/*9*/
create view View_Ocupacao_Veiculo_Por_Rota(rota, peso_dos_itens, capacidade_do_veiculo, ocupacao) as 
	select Rts.id_rota, sum(peso_kg), capacidade_kg, concat(round(( peso_kg/capacidade_kg * 100 ),2),'%') as ocupacao from Rotas as Rts
		join Veiculos as V on Rts.id_veiculo = V.id_veiculo
        join TiposVeiculo as TV on V.id_tipo_veiculo = TV.id_tipo_veiculo
        join ItensRota as IR on IR.id_rota = Rts.id_rota
        join Cargas as Crg on Crg.id_carga = IR.id_carga;

 /*10*/       
create view View_Clientes_Sem_Cargas_Perigosas(cliente) as
	select nome_razao_social from clientes as c
		join Cargas as Crg on Crg.id_cliente_rementente = c.id_cliente
			where eh_perigosa = false;
/*11*/
 create view View_Custo_Total_Manutencao_Por_Tipo_Veiculo(tipo_de_veiculo, custo_total) as
	select nome_tipo, custo from Manutencoes as mtc
    join Veiculos as V on mtc.id_veiculo = V.id_veiculo 
    join TiposVeiculo as TV on V.id_tipo_veiculo = TV.id_tipo_veiculo
    group by nome_tipo;

/*12*/
 create view View_Rotas_Por_Estado(Estado_Origem, Estado_Destino, rotas) as
	select nome_estado as origem, nome_estado as destino, count(id_rota) from Rotas as R
		join Cidades as C on R.id_cidade_origem = C.id_cidade and R.id_cidade_destino = C.id_cidade
        join Estados as E on C.id_estado = E.id_estado;
        
/*13*/
create view View_Motoristas_Maiores_50_Anos(motorista, CNH, Idade) as
	select nome_motorista, cnh , TIMESTAMPDIFF(YEAR, data_nascimento, CURDATE()) from Motoristas;
    
/*14*/
create view View_Cargas_Criticas_Em_Transito(carga, placa_do_veiculo, motorista) as
	select Crg.id_carga, placa, nome_motorista from Cargas as Crg
		join ItensRota as IR on IR.id_carga = Crg.id_carga
        join Rotas as R on IR.id_rota = R.id_rota
        join Veiculos as V on R.id_veiculo = V.id_veiculo
        join Motoristas as M on R.id_motorista = M.id_motorista
			where necessita_refrigeracao and eh_perigosa = true
				and status_rota = 'Em Trânsito';
/*
14. View_Cargas_Criticas_Em_Transito: Deve listar as cargas que são
perigosas ou necessitam de refrigeração e que estão em rotas com status 'Em
Trânsito', incluindo a placa do veículo e o nome do motorista.*/