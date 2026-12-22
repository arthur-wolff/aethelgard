extends Control

@onready var botao_rolar = $VBoxContainer/Rolar

@onready var label_resultado = $VBoxContainer/Resultado

func _ready():
	botao_rolar.pressed.connect(_on_botao_rolar_pressed)

func _on_botao_rolar_pressed():
	var sides = 20
	var rolls = 1
	var modifier = 0
	var dados = Dados.new()
	var resultados: Array = dados.rolar_dado(sides, rolls, modifier)
	label_resultado.text = "Resultado: " + str(resultados)
