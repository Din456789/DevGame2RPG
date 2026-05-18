extends CharacterBody2D
@onready var sprite_2d: AnimatedSprite2D = $"$AnimatedSprite"
var speed = 100.0
var last_direction_idle = "abajo"
var last_direction_run = "down"
#sistema de combate variables globales

var hp =100
var max_hp =100
var atacando = false
var dano = 25


func _physics_process(delta):
	get_input()
	move_and_slide()
	if Input.is_action_just_pressed("click_izquierdo"):
		atacar()


func atacar():
	if atacando :
		return 
	atacando = true
	print("atacando..")
	
	await get_tree().create_timer(0.5).timeout
	
	atacando = false

func get_input():
	var input_direction = Input.get_vector("left","right","up","down")
	
	if input_direction == Vector2.ZERO:
		velocity = Vector2.ZERO
		sprite_2d.play("idle_" + last_direction_idle)
		return
	
	if abs(input_direction.x) > abs(input_direction.y):
		if input_direction.x > 0:
			last_direction_idle = "derecha"
			last_direction_run = "right"
		else:
			last_direction_idle = "izquierda"
			last_direction_run = "left"
	else:
		if input_direction.y > 0:
			last_direction_idle = "abajo"
			last_direction_run = "down"
		else:
			last_direction_idle = "arriba"
			last_direction_run = "up"
	
	sprite_2d.play("run_" + last_direction_run)
	velocity = input_direction * speed
