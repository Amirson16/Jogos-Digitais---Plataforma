extends CharacterBody2D

var SPEED = 300
var GRAVITY = 980
var JUMP_VELOCITY = -400
var PULO = 0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


func _ready():
	if Global.posicao_checkpoint != Vector2.ZERO:
		global_position = Global.posicao_checkpoint
		global_position = Global.posicao_checkpoint + Vector2(-180, -150)
	pass
	
func _process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		
	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction * SPEED
	
	if Input.is_action_just_pressed("jump") and PULO > 1:
		PULO = PULO - 1
		velocity.y = JUMP_VELOCITY
	if is_on_floor():
		PULO = 2
		
	if is_on_floor():
		if velocity.x == 0:
			anim.play("idle")
		else:
			anim.play("walk")
	else:
		if velocity.y < 0:
			anim.play("jump")
		else:
			anim.play("fall")
	
	if direction < 0:
		anim.flip_h = true
	elif direction > 0:
		anim.flip_h = false

	move_and_slide()
