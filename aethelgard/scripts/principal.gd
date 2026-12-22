extends Control

@onready var botao_rolar = $VBoxContainer/Rolar

@onready var label_resultado = $VBoxContainer/Resultado

var heroi = Personagem.criar_guerreiro("Herói")
var inimigo = Personagem.criar_goblin("Goblin")


func _ready():
	botao_rolar.text = "Atacar"
	botao_rolar.pressed.connect(_ao_apertar_botao_rolar)

func _ao_apertar_botao_rolar():
	var resultado = Combate.atacar(heroi, inimigo)

	if not inimigo.esta_vivo():
		resultado += "\n%s foi derrotado!" % inimigo.nome
		botao_rolar.disabled = true
	

	label_resultado.text = resultado
	botao_rolar.text = "Atacar novamente"
	botao_rolar.disabled = not (heroi.esta_vivo() and inimigo.esta_vivo())
