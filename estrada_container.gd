# Arquivo: road_scroll.gd (Anexado ao EstradaContainer)
extends Node2D 

# Esta velocidade deve ser o quão rápido o carrinho parece estar avançando.
const SCROLL_SPEED = 450.0 

@onready var road_1 = $Road_1 as Sprite2D
@onready var road_2 = $Road_2 as Sprite2D
# Certifique-se que este valor está correto para a altura do seu sprite de estrada!
const ROAD_HEIGHT = 1000.0 

func _ready():
	# Posiciona a segunda estrada logo acima da primeira.
	road_2.position.y = -ROAD_HEIGHT

func _process(delta):
	# 1. Mover ambos os blocos de estrada para baixo (simula o avanço do carrinho)
	road_1.position.y += SCROLL_SPEED * delta
	road_2.position.y += SCROLL_SPEED * delta
	
	# 2. Lógica de Loop: Reposiciona a estrada que saiu da tela.
	
	# Se o bloco 1 saiu da tela
	if road_1.position.y >= ROAD_HEIGHT:
		# Move o bloco 1 para o topo, atrás do bloco 2
		road_1.position.y -= ROAD_HEIGHT * 2
		
	# Se o bloco 2 saiu da tela
	if road_2.position.y >= ROAD_HEIGHT:
		# Move o bloco 2 para o topo, atrás do bloco 1
		road_2.position.y -= ROAD_HEIGHT * 2
