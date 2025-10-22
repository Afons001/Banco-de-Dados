show databases;
show tables;

 -- inserindo dados no banco de dados - (Populando Dados)
 -- insert explicito
 
 desc tb_cliente;
 
insert into tb_cliente (cd_cliente, nm_cliente, nm_endereco, cd_cep, cd_cpf)
values (777, 'Nelson Roberto Lima', 'Rua Carlos Caldeira, 665', '11500630', '02905562870');

select * from tb_cliente;

insert into tb_cliente (cd_cliente, cd_cpf, nm_cliente, nm_endereco, cd_cep)
values (666, 'Lorena Isabela Brito', '48888890823', 'Rua Nove, 161' '11535350');

select * from tb_cliente;

-- insert implicito

desc tb_cliente;

insert into tb_cliente values
(555, 'Cecília Giovana Isabelly Galvão', '75125410829', 'Caminho Santa Gertrudes, 150', '11531380');

select * from tb_cliente; 

show tables;
desc tb_revendedor;
desc tb_comissao;
desc tb_produto;
desc tb_unidade;

insert into tb_unidade values
('PLT', 'Palete'),
('SAC', 'Saca');

select * from tb_unidade;
desc tb_produto;

insert into tb_produto values
(561, 'Coca-Cola 2L', 'plt', 10.25);

insert into tb_cliente values 
(720,'Ana Paula','Rua 17 n. 19','24358310','12113231000'),
(870,'Flávio Pereira','Av. Pres. Vargas, 10','22763931','2253412693'),
(110,'Jorge Marcelo','Rua Caiapo,13','30078500','1451226498'),
(222,'Lucia Port','Rua Itabira 123 lj 9','22124391','2812525393'),
(830,'Mauricio Oliva','Av. Paulista 1236 sl/ 2345','30126083','3281698574'),
(130,'Edmar Marques','Rua da Praia sn/',null,'234632842'),
(410,'Rodolfo Praça','Largo da Lapa 27 Sobrado','30078900','1273657123'),
(201,'Beth Franco','Av. Climério n.45','25679300','3284822303'),
(157,'Paulo Pedro','Tv. Morais c/3',null,'12736557123'),
(180,'Livio Rufo','Av Beira Mar n.1256','30077500','2176357102'),
(260,'Susana Yuqi','Rua Lopes Mendes, 12','30046500','1578985223'),
(290,'Renato Lima','Rua Meireles n. 123 bl2 sl 345','30225900','7887414700'),
(390,'Sebastiao Bolaños','Rua da Igreja n.10','30438700','0212587401'),
(234,'Jose Quintana','Quadra 3 bl. 3 sl. 1003','22841650','4887441212');
 
insert into tb_comissao VALUES
('A','Uma Estrela'),
('B','Duas Estrelas'),
('C','Tres Estrelas'),
('D','Quatro Estrelas'),
('E','Cinco Estrelas');
 
insert into tb_revendedor values 
(011,'João Raimundo','C'),
(240,'Antonio Trono','C'),
(720,'Felipe Welignton','A'),
(213,'Jonas Danta','A'),
(101,'Paulo Luka','C'),
(310,'Josias Brito','B'),
(250,'Maurício Xuxo','B');
 
 
insert into tb_unidade VALUES
('KG','Kilograma'),
('M','Metro'),
('L','Litro'),
('UN','Unidade'),
('G','Grama');
 
insert into tb_produto values
(25,'Queijo','Kg',5.97 * 2.1),
(31,'Chocolate','UN',3.87 * 2.2),
(78,'Vinho','L',120.00 * 2.5),
(22,'Linho','M',25.11 * 5.5),
(30,'Açucar','KG',3.30 * 5.4),
(53,'Linha','M',1.80 * 2.2),
(13,'Ouro','G',25.18 * 2.1),
(45,'Madeira','M',12.25 * 4.5),
(87,'Cano','M',15.97 * 2.3),
(77,'Papel','M',3.05 * 2.5);
 
insert into tb_pedido values
(121,'2024-02-01',410,310),
(97,'2024-02-01',720,101),
(101,'2024-03-07',720,101),
(137,'2024-06-06',720,720),
(148,'2024-06-06',720,101),
(189,'2024-06-06',870,213),
(104,'2024-07-09',110,101),
(203,'2024-07-09',830,250),
(98,'2024-12',410,310),
(143,'2023-12-13',201,101),
(105,'2023-12-13',180,240),
(111,'2024-02-01',260,240),
(103,'2024-02-01',260,11),
(91,'2024-03-07',260,11),
(138,'2024-06-06',260,11),
(108,'2024-06-06',290,310),
(119,'2024-03-07',390,250),
(172,'2024-03-07',410,11);
 
insert into item_pedido values
(121,25,10),
(121,31,35),
(97,77,20),
(101,31,9),
(101,78,18),
(101,13,5),
(98,77,5),
(148,45,8),
(148,31,7),
(148,77,3),
(148,25,10),
(148,78,30),
(104,53,32),
(203,31,6),
(189,78,45),
(143,31,20),
(143,78,10),
(105,78,10),
(111,25,10),
(111,78,70),
(103,53,37),
(91,77,40),
(138,22,10),
(138,77,35),
(138,53,18),
(108,13,17),
(119,77,40),
(119,13,6),
(119,22,10),
(119,53,43),
(137,13,8);

select * from tb_cliente;
select * from tb_pedido;
select * from tb_revendedor;
select * from item_pedido;
select * from tb_produto;
select * from tb_unidade;
select *from tb_comissao;