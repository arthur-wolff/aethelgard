class_name Classe
extends Resource

@export var nome: String
@export var dado_vida: int
@export var dado_dano: int #Provisorio
@export_enum("forca", "destreza", "constituicao", "inteligencia", "sabedoria", "carisma") var atributo_ataque: String = "forca"