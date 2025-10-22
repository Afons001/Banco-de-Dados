/* 
Afonso Cesar dos Santos 24086
Miguel Lima Santos 24195
*/

select distinct m.nome_motorista, r.id_rota
from motoristas m
join rotas r ON m.id_motorista = r.id_motorista
join ItensRota ir ON r.id_rota = ir.id_rota
join cargas c ON ir.id_carga = c.id_carga
where c.peso_kg > 
(
    select avg(peso_kg) from cargas
);

select cl.nome_razao_social
from clientes cl
join cargas ca on cl.id_cliente = ca.id_cliente_rementente
join ItensRota ir on ca.id_carga = ir.id_carga
join rotas r on ir.id_rota = r.id_rota
join cidades ci on r.id_cidade_destino = ci.id_cidade
group by cl.nome_razao_social
having count(distinct ci.id_estado) >= 3;

select v.placa
from veiculos v
join rotas r on v.id_veiculo = r.id_veiculo
join ItensRota ir on r.id_rota = ir.id_rota
join Cargas c on ir.id_carga = c.id_carga
group by v.placa
having sum(case when c.eh_perigosa = true then 1 else 0 end) = 0;

select c.descricao, r.id_rota
from cargas c
join ItensRota ir on c.id_carga = ir.id_carga
join Rotas r on ir.id_rota = r.id_rota
where timestampdiff(hour, r.data_chegada_prevista, r.data_chegada_real) > 24;

select distinct cl.nome_razao_social
from Clientes cl
where cl.id_cliente in 
(
    select id_cliente_rementente from Cargas
) 
and cl.id_cliente in
(
    select id_cliente_destinatario from Cargas
);

select r.id_rota, c.nome_cidade
from rotas r
join cidades c on r.id_cidade_origem = c.id_cidade
where c.id_cidade in (
    select id_cidade from cidades where populacao < 1000
);

select v.placa
from veiculos v
join manutencoes m on v.id_veiculo = m.id_veiculo
where m.tipo_manutencao = 'Corretiva'
group by v.placa
having count(*) > 1;

select m.nome_motorista
from motoristas m
join rotas r on m.id_motorista = r.id_motorista
where m.id_motorista in 
(
    select id_motorista
    from rotas
    group by id_motorista
    having count(distinct id_cidade_origem + id_cidade_destino) > 2
);

select distinct tv.nome_tipo
from tiposveiculo tv
join veiculos v on tv.id_tipo_veiculo = v.id_tipo_veiculo
where tv.id_tipo_veiculo not in 
(
    select distinct v.id_tipo_veiculo
    from veiculos v
    join rotas r on v.id_veiculo = r.id_veiculo
    join itensrota ir on r.id_rota = ir.id_rota
    join cargas c on ir.id_carga = c.id_carga
    where c.eh_perigosa = true
);

select distinct cl.nome_razao_social
from clientes cl
join cargas ca on cl.id_cliente = ca.id_cliente_rementente
where ca.peso_kg > 
(
    select avg(peso_kg) from cargas
);

select m.nome_motorista
from motoristas m
join rotas r on r.id_motorista = m.id_motorista
where r.id_rota in 
(
    select id_rota
    from rotas
    where data_chegada_real is null
)
group by m.id_motorista
having count(r.id_rota) >= 2;

select ci.nome_cidade, count(*) as qtd_refrigeradas
from cidades ci
join rotas r on r.id_cidade_destino = ci.id_cidade
join itensrota ir on r.id_rota = ir.id_rota
join cargas ca on ir.id_carga = ca.id_carga
where ca.necessita_refrigeracao = true
group by ci.nome_cidade
order by qtd_refrigeradas desc;

select v.placa
from veiculos v
join rotas r on v.id_veiculo = r.id_veiculo
join cidades c on r.id_cidade_destino = c.id_cidade
group by v.placa
having count(distinct c.id_estado) > 5;

select c.descricao
from cargas c
join clientes cr on c.id_cliente_rementente = cr.id_cliente
join clientes cd on c.id_cliente_destinatario = cd.id_cliente
where cr.id_cidade = cd.id_cidade;

select distinct m.nome_motorista
from motoristas m
where m.id_motorista not in 
(
    select r.id_motorista
    from rotas r
    where r.data_chegada_real > r.data_chegada_prevista
);

select tv.nome_tipo, count(*) as total_rotas
from tiposveiculo tv
join veiculos v on tv.id_tipo_veiculo = v.id_tipo_veiculo
join rotas r on v.id_veiculo = r.id_veiculo
where r.status_rota = 'finalizada'
group by tv.nome_tipo
order by total_rotas desc;