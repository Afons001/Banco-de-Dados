-- Procedure que mostra os beneficiários por cidade
call spBeneficiarios_Cidade('Acrelândia');
	/* Cidades onde há Beneficiários para se ultilizar a procedure
	'Acrelândia' / 'Bacabal' / 'Brasiléia' / 'Brejo' / 'Codó' / 'Cruzeiro do Sul' / 'Feijó'
	'Gurupi' / 'Imperatriz' / 'Porto Walter' / 'Ribamar Fiquene' / 'Rio Branco' / 'São Luís'
	'Sena Madureira' / 'Tarauacá' / 'Timon' */
    
-- Procedure que mostra os cursos que os beneficiários participaram.
call spCursos_Beneficiario(645);
	-- Os beneficiários vão de 601 até 750
    
-- Procedure que mostra os beneficiários filtrados pelo estado civil
call spBeneficiarios_Estado_Civil('Casado');
	-- Solteiro / Casado / Viúvo / Divorciado / Separado
    
-- Procedure que mostra qual benefício cada beneficiário tem
call spBeneficios_Beneficiario('681');
	-- Os beneficiários vão de 601 até 750
    
-- Procedure que mostra os beneficiários que tiveram vulnerabilidade registrada em uma triagem
call spTriagem_Vulnerabilidade('Doença crônica sem assistência');
	/* Vulnerabilidades para se usar na procedure
    'Analfabetismo ou baixa escolaridade' / 'Baixa renda' / 'Dependência química na família' / 'Desemprego' 
    'Dificuldade de acesso à saúde' / 'Discriminação racial ou de gênero' / 'Doença crônica sem assistência'
    'Falta de moradia' / 'Pessoa com deficiência' / 'Situação de rua' / 'Violência doméstica' */
    
