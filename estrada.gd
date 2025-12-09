# Arquivo: road_scroll.gd (Anexado ao nó Estrada/Ground/etc.)
extends TileMapLayer

# Esta deve ser a mesma velocidade que seu carrinho 'andaria'
const SCROLL_SPEED = 300

func _process(delta):
	# Move a estrada para baixo (Y positivo)
	position.y += SCROLL_SPEED * delta
	
	# Lógica de Repetição (Para a estrada parecer infinita)
	# Se a estrada sair da tela, você precisa redefini-la para o topo.
	# Você precisará saber a altura total do seu sprite da estrada.
	var road_height = 1000 # Substitua pelo tamanho vertical do seu sprite/tilemap
	if position.y > road_height:
		# Move o nó de volta para cima, para continuar o ciclo de rolagem
		position.y -= road_height 
