extends Control

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	#get_tree().change_scene_to_file("res://world/mundo.tscn")  # ✅ sin pass antes
	get_tree().change_scene_to_file("res://seleccion_clase/seleccion_clase.tscn")

func _on_salir_pressed() -> void:
	get_tree().quit()

func _on_cargar_pressed() -> void:
	print("Cargar partida")

func _on_opciones_pressed():
	print("Opciones")
