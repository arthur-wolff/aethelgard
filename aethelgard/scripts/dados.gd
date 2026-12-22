class_name Dados

static func rolar_dado(sides: int, rolls: int = 1) -> Array[int]:
	var resultados: Array[int] = []
	for i in range(rolls):
		var resultado = randi_range(1, sides + 1)
		resultados.append(resultado)
	return resultados

static func rolar(sides: int, rolls: int = 1, modifier: int =0)-> int:
	var total := modifier
	for i in rolar_dado(sides, rolls):
		total += i
	return total

static func rolar_d20 () -> int:
	return rolar(20)
