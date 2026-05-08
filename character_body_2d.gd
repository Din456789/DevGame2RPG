extends CharacterBody2D

const SPEED = 80

func _ready():
	pass

func _physics_process(_delta):
	var direction = Vector2.ZERO
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	velocity = direction.normalized() * SPEED
	move_and_slide()

	var anim = get_node("$AnimatedSprite")
	if direction.y > 0:
		anim.play("caminar_abajo")
	elif direction.y < 0:
		anim.play("caminar_arriba")
	elif direction.x > 0:
		anim.play("caminar_derecha")
	elif direction.x < 0:
		anim.play("caminar_izquierda")
	else:
		anim.stop()
