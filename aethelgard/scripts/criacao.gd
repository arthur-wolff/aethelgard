extends Control

@onready var nome: LineEdit = $VBoxContainer/Nome
@onready var guerreiro_bt: Button = $VBoxContainer/Guerreiro
@onready var ladino_bt: Button = $VBoxContainer/Ladino

func _ready() -> void:
	guerreiro_bt.pressed.connect(func(): _comecar(Personagem.criar_guerreiro(_ler_nome())))
	ladino_bt.pressed.connect(func (): _comecar(Personagem.criar_ladino(_ler_nome())))

func _ler_nome() -> String:
	var texto:= nome.text.strip_edges()
	return "Heroi" if texto.is_empty() else texto

func _comecar(heroi: Personagem) -> void:
	print("Começando com ", heroi.nome)
	Jogo.heroi = heroi
	var erro := get_tree().change_scene_to_file("res://scenes/principal.tscn")
	print("Resultado: ", error_string(erro))
