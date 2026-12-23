class_name Personagem

extends RefCounted

var nome: String
var hp: int
var max_hp: int
var ca: int
var bonus_ataque: int
var bonus_dano: int = 0
var dado_dano: int = 6
var pocoes: int = 3

func _init(nome: String, hp: int, ca: int, bonus_ataque: int, bonus_dano: int = 0, dado_dano: int = 6):
	self.nome = nome
	self.hp = hp
	self.max_hp = hp
	self.ca = ca
	self.bonus_ataque = bonus_ataque
	self.bonus_dano = bonus_dano
	self.dado_dano = dado_dano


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

static func criar_guerreiro(nome: String) -> Personagem:
	return Personagem.new(nome, 20, 12, 2, 3, 8)

static func criar_ladino(nome: String) -> Personagem:
	return Personagem.new(nome, 12, 14, 2, 3, 6)

static func criar_goblin (nome: String = "goblin") -> Personagem:
	return Personagem.new(nome, 7, 10, 4, 2, 6)

static func criar_esqueleto(nome: String = "esqueleto") -> Personagem:
	return Personagem.new(nome, 10, 12, 2, 8 )

static func criar_boss(nome: String = "Guardiao") -> Personagem:
	return Personagem.new(nome,25, 13, 5, 10)
