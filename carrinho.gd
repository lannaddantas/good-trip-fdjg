extends CharacterBody2D

# --- CONFIGURAÇÕES ---
const SPEED = 500.0 
var health = 7

# Referência ao Label de Vida (HUD)
# O caminho "../CanvasLayer/LabelVida" depende de onde você criou o nó.
# Ajuste conforme a sua árvore de cena!
@onready var label_vida = $"CanvasLayer/LabelVida" 

# Variável de memória
var estava_na_parede: bool = false
@onready var anime = $anime as AnimatedSprite2D

func _ready() -> void:
	# Atualiza o texto assim que o jogo começ
	atualizar_hud()

func _physics_process(delta: float) -> void:
	
	# --- 1. OBTER INPUT ---
	var input_x := Input.get_axis("move_left", "move_right")
	var input_y: float = 0.0
	if Input.is_action_pressed("move_forward"):
		input_y = -1.0 
	
	# --- 2. MOVIMENTO ---
	var direction := Vector2(input_x, input_y)
	
	if direction.length() > 0:
		velocity = direction.normalized() * SPEED
	else:
		velocity = velocity.move_toward(Vector2.ZERO, SPEED * delta) 
		
	# --- 3. MOVER E DESLIZAR ---
	move_and_slide()
	
	# --- 4. VERIFICAÇÃO DE DANO ---
	gerenciar_colisao_parede()

func gerenciar_colisao_parede() -> void:
	var tocando_parede_agora = false
	
	# Verifica colisões deste frame
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		if collider is TileMap or collider is TileMapLayer:
			tocando_parede_agora = true
			break 
	
	# Lógica de Travamento de Dano
	if tocando_parede_agora:
		if not estava_na_parede:
			aplicar_dano()
			estava_na_parede = true 
	else:
		estava_na_parede = false

func aplicar_dano() -> void:
	# Se já morreu, não faz nada (evita bugs de reiniciar 2x no mesmo frame)
	if health <= 0:
		return

	health -= 1
	atualizar_hud()
	print("Dano recebido! Vida restante: ", health)
	
	# VERIFICAÇÃO DE MORTE
	if health <= 0:
		morte()
	else:
		# Só pisca vermelho se ainda estiver vivo
		anime.modulate = Color(1, 0, 0) 
		await get_tree().create_timer(0.2).timeout
		anime.modulate = Color(1, 1, 1) 

func morte() -> void:
	print("O personagem pereceu! Reiniciando o sistema...")
	# Função nativa do Godot para reiniciar a cena atual
	get_tree().reload_current_scene()
	
# Nova função dedicada para cuidar do texto
func atualizar_hud() -> void:
	if label_vida:
		label_vida.text = "Vidas: " + str(health)
