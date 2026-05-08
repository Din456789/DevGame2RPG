extends CharacterBody2D
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D

#variables globales
var speed = 100.0

var last_direction = "down"

func _physics_process(delta):
	#print(input_direction)
	get_input()
	
	
	
	
	move_and_slide()
	
	
	

func get_input():
		var input_direction = Input.get_vector("left","right","up","down")
		
		if(input_direction == Vector2.ZERO):
			velocity = Vector2.ZERO
			uptade_animation("idl")
			return
		
		
		if abs(input_direction.x) > abs(input_direction.y):
			#Movimiento horizontal
			if(input_direction.x) > 0:
				last_direction = "right"
			else:
				last_direction = "left"
		else:
			#Movimiento Vertical
			if(input_direction.y) > 0:
				last_direction = "down"
			else:
				last_direction = "up"
		
		uptade_animation("run")
		velocity = input_direction *speed


func uptade_animation(state):
	sprite_2d.play(state+"_"+last_direction)
