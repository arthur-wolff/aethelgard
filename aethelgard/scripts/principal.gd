extends Control

@onready var botao_rolar = $VBoxContainer/Rolar

@onready var botao_pocao = $VBoxContainer/Pocao

@onready var label_resultado = $VBoxContainer/Resultado

var heroi = Personagem.criar_guerreiro("Herói")
var inimigo = Personagem.criar_goblin("Goblin")
var turno = 1

func _ready():
	botao_rolar.text = "Atacar"
	botao_pocao.text = "Beber Poção"
	botao_rolar.pressed.connect(_ao_atacar)
	botao_pocao.pressed.connect(_ao_apertar_botao_pocao)

	if Dados.rolar_d20() > Dados.rolar_d20():
		_turno_inimigo("Turno do Goblin")
	else:
		_atualizar("Seu turno")
	
	

func _ao_atacar():
	_turno_inimigo(Combate.atacar(heroi,inimigo))
	

func _ao_apertar_botao_pocao():
	if heroi.esta_vivo():
		_turno_inimigo(heroi.beber_pocao())
		if heroi.pocoes <= 0:
			botao_pocao.disabled = true

func _turno_inimigo(texto:String):
	if inimigo.esta_vivo():
		texto += "\n" + Combate.atacar(inimigo,heroi)
	
	_atualizar(texto)

func _atualizar(texto:String):
	label_resultado.text = texto + "\nHeroi: %d HP | Goblin: %d HP" %[heroi.hp, inimigo.hp]

	var acabou := not (heroi.esta_vivo() and inimigo.esta_vivo())
	botao_rolar.disabled = acabou
	botao_pocao.disabled = acabou or heroi.pocoes==0