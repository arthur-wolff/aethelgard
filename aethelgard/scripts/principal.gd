extends Control

@onready var botao_rolar = $VBoxContainer/Rolar

@onready var label_resultado = $VBoxContainer/Resultado

func _ready():
	botao_rolar.pressed.connect(_on_botao_rolar_pressed)

	var heroi = Personagem.criar_guerreiro("Teste")
	print("Nome: %s, HP: %d/%d, CA: %d, Bônus de Ataque: %d" % [heroi.nome, heroi.hp, heroi.max_hp, heroi.ca, heroi.bonus_ataque])
	heroi.receber_dano(5)
	print("Nome: %s, HP: %d/%d, CA: %d, Bônus de Ataque: %d" % [heroi.nome, heroi.hp, heroi.max_hp, heroi.ca, heroi.bonus_ataque])

func _on_botao_rolar_pressed():
	var sides = 20
	var rolls = 1
	var modifier = 0
	var dados = Dados.new()
	var resultados: Array = dados.rolar_dado(sides, rolls, modifier)
	label_resultado.text = "Resultado: " + str(resultados)
