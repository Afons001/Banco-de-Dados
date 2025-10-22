use db_registro_alugueis;

INSERT INTO tb_cliente VALUES
(101, '12345678901', 'João Silva', '1001', '21987654321', 'Rio de Janeiro'),
(102, '98765432100', 'Maria Oliveira', '1002', '21912345678', 'São Paulo'),
(103, '11223344556', 'Carlos Pereira', '1003', '21998765432', 'Belo Horizonte'),
(104, '99887766554', 'Ana Santos', '1004', '21987654320', 'Curitiba'),
(105, '22334455667', 'Fernanda Lima', '1005', '21912345679', 'Porto Alegre'),
(106, '33445566778', 'Roberto Costa', '1006', '21923456789', 'Salvador'),
(107, '44556677889', 'Juliana Rocha', '1007', '21934567890', 'Florianópolis');

show tables;

select * from tb_aluguel;

INSERT INTO tb_carro VALUES 
(201, '9BWZZZ377VT004123', 'Fusca', 'azul', 1978, 15000),
(202, '1HGCM82633A123456', 'Civic', 'preto', 2020, 90000),
(203, '2C3CCACG8GH123456', 'Dodge Charger', 'vermelho', 2019, 120000),
(204, '5N1AR2MN0EC123456', 'Pathfinder', 'branco', 2021, 150000),
(205, 'WDBUF56JX7A123456', 'Mercedes-Benz C-Class', 'prata', 2018, 200000),
(206, '1FTEW1EF3JKD12345', 'Ford F-150', 'cinza', 2022, 180000),
(207, '3CZRE3H5XJG123456', 'Honda HR-V', 'verde', 2023, 110000);

INSERT INTO tb_aluguel VALUES 
(101, 201, '2024-01-10', '2024-01-15', 500),
(102, 202, '2024-02-05', '2024-02-10', 750),
(103, 203, '2024-03-12', '2024-03-20', 900),
(104, 204, '2024-04-01', '2024-04-05', 650),
(105, 205, '2024-05-20', '2024-05-25', 1100),
(106, 206, '2024-06-15', '2024-06-22', 850),
(107, 207, '2024-07-10', '2024-07-15', 600);
