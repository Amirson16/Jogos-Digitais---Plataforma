extends Area2D
@export var velocidade: float = 50.0
@export var distancia: float = 100.0

var posicao_inicial_y: float
var descendo: bool = true

func _ready():
	posicao_inicial_y = position.y

func _process(delta):
	if descendo:
		position.y += velocidade * delta
		if position.y >= posicao_inicial_y + distancia:
			descendo = false # Bateu no limite de baixo, começa a subir
	else:
		position.y -= velocidade * delta
		if position.y <= posicao_inicial_y - distancia:
			descendo = true # Bateu no limite de cima, começa a descer
func _on_body_entered(body):
	if body.name == "Player":
		get_tree().reload_current_scene()
