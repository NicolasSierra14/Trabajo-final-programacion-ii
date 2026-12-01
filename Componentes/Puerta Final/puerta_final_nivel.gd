## Puerta por donde el jugador debe pasar al completar el objetivo del nivel e ir al siguiente.
extends Area2D

## Variable que guarda el sprite de la puerta.
@onready var sprite_puerta : AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	sprite_puerta.visible = false
	if not body_entered.is_connected(_on_body_entered): #Conecta al iniciar el juego la deteccion con el Player.
		body_entered.connect(_on_body_entered)

func _physics_process(delta):
	if VariablesGlobales.cantidad_zona_alquimica_necesarias >= 3:
		sprite_puerta.visible = true

## Detecta el momento en que un cuerpo entra en el área de la puerta.
func _on_body_entered(body):
	if body is Player:
		if VariablesGlobales.cantidad_zona_alquimica_necesarias >= 3:
			get_tree().change_scene_to_file("res://Escenas/Niveles/Nivel 1/ganaste_Nivel_1.tscn")
