extends Node2D

var frijol_recogido = false
var vidas = 3
var fuente

func _ready():
	fuente = SystemFont.new()

func _process(_delta):
	queue_redraw()

func _draw():
	# Frijol dorado
	if not frijol_recogido:
		draw_circle(Vector2(520, 170), 15, Color(1, 0.85, 0))

	# Meta (puerta)
	draw_rect(Rect2(1060, 340, 50, 60), Color(0, 0.8, 0))

	# HUD - vidas
	draw_string(fuente, Vector2(20, 40),
		"Vidas: " + str(vidas), HORIZONTAL_ALIGNMENT_LEFT, -1, 26, Color.WHITE)

	# HUD - frijol
	var msg = "Frijol recogido!" if frijol_recogido else "Busca el frijol dorado"
	draw_string(fuente, Vector2(20, 72),
		msg, HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color.YELLOW)

	# Instrucciones
	draw_string(fuente, Vector2(300, 630),
		"Flechas: mover  |  Espacio: saltar",
		HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color.LIGHT_GRAY)
