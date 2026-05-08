extends Control

func _ready():
	$HBoxContainer/TextureButton.pressed.connect(_on_knight_pressed)
	$HBoxContainer/TextureButton2.pressed.connect(_on_mage_pressed)
	$HBoxContainer/TextureButton3.pressed.connect(_on_archer_pressed)

func _on_knight_pressed():
	GameData.clase = "caballero"
	get_tree().change_scene_to_file("res://mundo.tscn")

func _on_mage_pressed():
	GameData.clase = "hechicero"
	get_tree().change_scene_to_file("res://mundo.tscn")

func _on_archer_pressed():
	GameData.clase = "arquero"
	get_tree().change_scene_to_file("res://mundo.tscn")
