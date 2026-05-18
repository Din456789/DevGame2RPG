extends Control


func _on_caballero_pressed():
	GameData.clase_seleccionada = "caballero"
	get_tree().change_scene_to_file("res://world/mundo.tscn")
