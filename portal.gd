extends Area2D

@export var proxima_fase: PackedScene

func _on_body_entered(body):
	if body.name == "Player":
		if proxima_fase != null:
			get_tree().change_scene_to_packed(proxima_fase)
