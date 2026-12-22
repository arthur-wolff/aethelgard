class_name Combate

static func atacar(atacante: Personagem, alvo:Personagem) -> String:
	var ataque = Dados.rolar_d20() + atacante.bonus_ataque

	if ataque == 1 or (ataque != 20 and ataque < alvo.ca):
		return "%s ERROU o Ataque" % atacante.nome
	
	var dano = Dados.rolar(atacante.dado_dano) + atacante.bonus_dano

	if ataque == 20:
		dano += Dados.rolar(atacante.dado_dano)
	
	alvo.receber_dano(dano)

	return "%s acertou %s e causou %d de dano" % [atacante.nome, alvo.nome, dano]
