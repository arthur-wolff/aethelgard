class_name SistemaNivel

extends Resource

signal subiu_de_nivel(novo_nivel: int, bonus_proeficiencia: int)

const XP_POR_NIVEL: Array[int] = [
	0,       # índice 0 (não usado)
	0,       # 1
	300,     # 2
	900,     # 3
	2700,    # 4
	6500,    # 5
	14000,   # 6
	23000,   # 7
	34000,   # 8
	48000,   # 9
	64000,   # 10
	85000,   # 11
	100000,  # 12
	120000,  # 13
	140000,  # 14
	165000,  # 15
	195000,  # 16
	225000,  # 17
	265000,  # 18
	305000,  # 19
	355000,  # 20
	405000,  # 21
	455000,  # 22
	505000,  # 23
	555000,  # 24
	605000,  # 25
	655000,  # 26
	705000,  # 27
	755000,  # 28
	805000,  # 29
	855000,  # 30
]

@export var nivel: int = 1
@export var xp_atual: int = 0
@export var bonus_proeficiencia: int = 2

func ganhar_xp(quantidade: int) -> void:
	if quantidade <= 0:
		return

	xp_atual += quantidade
	_verifica_level_up()

func _verifica_level_up() -> void:
	var nivel_max := XP_POR_NIVEL.size() - 1
	while nivel < nivel_max and xp_atual >= XP_POR_NIVEL[nivel + 1]:
		nivel += 1
		bonus_proeficiencia = calcula_bonus_proeficiencia(nivel)
		subiu_de_nivel.emit(nivel, bonus_proeficiencia)

func calcula_bonus_proeficiencia(nivel_alvo: int) -> int:
	var n := clampi(nivel_alvo, 1, XP_POR_NIVEL.size() - 1)
	return 2 + int((n - 1) / 4.0)

func xp_para_prox_nivel() -> int:
	var nivel_max := XP_POR_NIVEL.size() - 1
	if nivel >= nivel_max:
		return 0
	return XP_POR_NIVEL[nivel + 1] - xp_atual