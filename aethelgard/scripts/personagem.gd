class_name Personagem

extends RefCounted

#Caracateriscas do Personagem
var nome: String
var raca: Raca
var classe: Classe
var alinhamento: String = "Neutro"
var nivel: int
var progressao: SistemaNivel

# Atributos do Persoangem
var forca: int
var destreza: int
var constituicao: int
var inteligencia: int
var sabedoria: int
var carisma: int

#Status do Personagem
var hp: int
var max_hp: int
var ca: int
var bonus_proeficiencia: int
var bonus_ataque: int
var bonus_dano: int = 0
var dado_dano: int = 6



var pocoes: int = 3

func _init(novo_nome: String,nova_raca: Raca = null, nova_classe: Classe = null, atributos: Dictionary = {}):
	nome = novo_nome
	raca = nova_raca
	classe = nova_classe

	for a in atributos:
		set(a, atributos[a])
	
	if raca:
		for a in raca.bonus_atributo:
			set(a, get(a) + raca.bonus_atributo[a])

	progressao = SistemaNivel.new()
	progressao.nivel = clampi(nivel, 1, SistemaNivel.XP_POR_NIVEL.size()-1)
	progressao.xp_atual = SistemaNivel.XP_POR_NIVEL[progressao.nivel]
	progressao.bonus_proeficiencia = progressao.calcula_bonus_proeficiencia(progressao.nivel)
	progressao.subiu_de_nivel.connect(_ao_subir_nivel)

	nivel = progressao.nivel
	bonus_proeficiencia = progressao.bonus_proeficiencia

	if classe:
		max_hp = maxi(1, classe.dado_vida + calcula_modificadores(constituicao))
		hp = max_hp
		ca = 10 + calcula_modificadores(destreza)
		dado_dano = classe.dado_dano
		_atualizar_bonus()

func _atualizar_bonus():
	bonus_ataque = calcula_modificadores(get(classe.atributo_ataque)) + bonus_proeficiencia


func calcula_modificadores(atributo: int) -> int:
	var modificador: int

	modificador = floori((atributo - 10)/2.0)

	return modificador

func _ao_subir_nivel (novo_nivel: int, bonus_prof: int):
	if not classe:
		return
	
	nivel = novo_nivel
	bonus_proeficiencia = bonus_prof
	max_hp += maxi(1,Dados.rolar(classe.dado_vida) + calcula_modificadores(constituicao))
	hp = max_hp
	_atualizar_bonus()



func beber_pocao() -> String:
	if pocoes > 0:
		var cura = Dados.rolar(4, 2, 2)  # Rola 2d4 + 1
		hp = min(hp + cura, max_hp)
		pocoes -= 1
		return "%s bebeu uma poção e recuperou %d de HP!" % [nome, cura]
	else:
		return "%s não tem mais poções!" % nome

func receber_dano(dano: int):
	hp = max(hp-dano, 0)

func esta_vivo() -> bool:
	return hp > 0

static func criar_guerreiro(novo_nome: String) -> Personagem:
	return Personagem.new(novo_nome, load("res://data/racas/humano.tres"), load("res://data/classes/guerreiro.tres"),{"forca": 16, "destreza": 10, "constituicao": 12})

static func criar_ladino(novo_nome: String) -> Personagem:
	return Personagem.new(novo_nome,load("res://data/racas/humano.tres"),load("res://data/classes/ladino.tres"),
		{"forca": 10, "destreza": 16, "constituicao": 12})

static func criar_monstro(novo_nome: String, vida: int, defesa: int, ataque: int, dado: int, dano: int) -> Personagem:
	var p := Personagem.new(novo_nome)
	p.max_hp = vida
	p.hp = vida
	p.ca = defesa
	p.bonus_ataque = ataque
	p.dado_dano = dado
	p.bonus_dano = dano
	return p

static func criar_goblin() -> Personagem:
	return criar_monstro("Goblin", 7, 13, 4, 6, 2)

static func criar_esqueleto() -> Personagem:
	return criar_monstro("Esqueleto", 10, 13, 4, 6, 2)

static func criar_boss() -> Personagem:
	return criar_monstro("Guardião", 25, 14, 5, 8, 2)
