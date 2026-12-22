class_name Personagem

extends RefCounted

var nome: String
var hp: int
var max_hp: int
var ca: int
var bonus_ataque: int

func _init(nome: String, hp: int, ca: int, bonus_ataque: int):
    self.nome = nome
    self.hp = hp
    self.max_hp = hp
    self.ca = ca
    self.bonus_ataque = bonus_ataque

func receber_dano(dano: int):
    hp = maxi(hp-dano, 0)

func esta_vivo() -> bool:
    return hp > 0

static func criar_guerreiro(nome: String) -> Personagem:
    return Personagem.new(nome, 20, 12, 2)

static func criar_ladino(nome: String) -> Personagem:
    return Personagem.new(nome, 12, 14, 2)

