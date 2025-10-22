/*a call de beneficiario, aceita todos os valores dos inserts, mas é necessário colocar a letra de comando do crud*/
call spCrudBeneficiario('d', 656, 'João Pereira', '1980-06-06', '293847561', '84736251093', 'Rua das Flores, 774', '91827364', 'Casa', '2', 'Aposentado', 'N', '2021-08-19', 1001, 1003, 450);

/*A call contato aceita todos os valores dos inserts, mas precisa colocar a letra referente ao crud*/
call spCrudContato('c', 791, '11987650001', 'ana.silva@gmail.com', 601);

/*A call de curso precisa dos valores dos inserts e a letra referente ao comando do crud*/
call spCrudBeneficiarioCurso('r', 601, 771, 'Janeiro', 2023);