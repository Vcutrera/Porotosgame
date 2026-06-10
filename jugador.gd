extends CharacterBody2D

const VELOCIDAD = 200.0
const FUERZA_SALTO = -550.0
const GRAVEDAD = 980.0

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += GRAVEDAD * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = FUERZA_SALTO

	if Input.is_action_pressed("ui_left"):
		velocity.x = -VELOCIDAD
	elif Input.is_action_pressed("ui_right"):
		velocity.x = VELOCIDAD
	else:
		velocity.x = 0

	move_and_slide()

	var mundo = get_parent()

	# Recoger frijol
	if not mundo.frijol_recogido:
		var dist_frijol = global_position.distance_to(Vector2(520, 170))
		if dist_frijol < 30:
			mundo.frijol_recogido = true

	# Llegar a la meta
	var dist_meta = global_position.distance_to(Vector2(1085, 365))
	if dist_meta < 40:
		get_tree().quit()

	# Caer al vacio
	if global_position.y > 600:
		mundo.vidas -= 1
		global_position = Vector2(80, 340)
		velocity = Vector2.ZERO
		if mundo.vidas <= 0:
			get_tree().quit()
