extends Control

@onready var botao_rolar = $VBoxContainer/Rolar

@onready var botao_pocao = $VBoxContainer/Pocao
@onready var avancar_bt = $VBoxContainer/Avancar

@onready var label_resultado = $VBoxContainer/Resultado

var heroi: Personagem = Jogo.heroi
var salas: Array[Personagem] = [
	Personagem.criar_goblin(),
	Personagem.criar_esqueleto(),
	Personagem.criar_boss(),
]
var sala : = 0
var inimigo = Personagem


func _ready():
	botao_rolar.text = "Atacar"
	botao_pocao.text = "Beber Poção"
	avancar_bt.text = "Avancar"
	botao_rolar.pressed.connect(_ao_atacar)
	botao_pocao.pressed.connect(_ao_apertar_botao_pocao)
	avancar_bt.pressed.connect(_ao_avancar)
	_entrar_sala()

func _entrar_sala():
	inimigo = salas[sala]
	var texto := "SALA %d: %s" %[sala+1, inimigo.nome]

	if Dados.rolar_d20() > Dados.rolar_d20():
		_turno_inimigo(texto + "Age primeiro")
	else :
		_atualizar(texto + "Voce comeca")
	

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
	var perdeu := not heroi.esta_vivo()
	var venceu: bool = not inimigo.esta_vivo()
	var fim: bool = perdeu or (venceu and sala == salas.size() - 1)

	texto += "\n%s: %d PV | %s: %d PV" % [heroi.nome, heroi.hp, inimigo.nome, inimigo.hp]
	if perdeu:
		texto += "\nDerrota!"
	elif fim:
		texto += "\nVitória!"
	label_resultado.text = texto

	botao_rolar.visible = not (perdeu or venceu)
	botao_pocao.visible = botao_rolar.visible
	botao_pocao.disabled = heroi.pocoes == 0
	avancar_bt.visible = perdeu or venceu
	avancar_bt.text = "Jogar de novo" if fim else "Próxima sala"

func _ao_avancar():
	if not heroi.esta_vivo() or (sala == salas.size() - 1):
		get_tree().change_scene_to_file("res://scenes/criacao.tscn")
		return
	sala += 1
	heroi.hp = heroi.max_hp  # descanso entre as salas
	_entrar_sala()
