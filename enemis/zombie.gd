extends CharacterBody2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

#variables globales para el enemigo 

var hp = 100
var max_hp =100
var speed=50
var player = null
var muerto = false


func  _ready() -> void:
	sprite.play("idle_abajo")
	player = get_tree().get_first_node_in_group("player")
	print("player encontrado: ", player)


func _physics_process(delta: float) -> void:
	if muerto:
		return
	
	if player:
		var direccion = (player.global_position - global_position).normalized()
		print("zombie global: ", global_position, " player global: ", player.global_position)	
		velocity = direccion * speed
		move_and_slide()
		sprite.play("run_abajo")

func resibir_danio(cantidad):
	if muerto:
		return
	hp=hp-cantidad
	sprite.play("hurt")
	
	if hp<=0:
		morir()


func morir():
	muerto = true
	sprite.play("death")
	await sprite.animation_finished
	queue_free()
	
