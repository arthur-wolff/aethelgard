class_name Dados

func rolar_dado(sides: int, rolls: int = 1, modifier: int = 0) -> Array:
	var resultados: Array = []
	for i in range(rolls):
		var resultado = randi() % sides + 1 + modifier
		resultados.append(resultado)
	return resultados
