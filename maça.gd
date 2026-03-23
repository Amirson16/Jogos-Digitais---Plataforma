extends Area2D

func _on_body_entered(body):
	print("Encostou na fruta: ", body.name)
	if body.name == "Player":
		Global.posicao_checkpoint = global_position
		queue_free()
