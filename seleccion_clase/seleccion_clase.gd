extends CanvasLayer

func _ready():
	var ui = Control.new()
	ui.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(ui)
	
	# Fondo oscuro
	var fondo = ColorRect.new()
	fondo.set_anchors_preset(Control.PRESET_FULL_RECT)
	fondo.color = Color(0.1, 0.1, 0.15)
	ui.add_child(fondo)
	
	# Título
	var titulo = Label.new()
	titulo.text = "Elige tu Clase"
	titulo.add_theme_font_size_override("font_size", 40)
	titulo.position = Vector2(440, 80)
	titulo.size = Vector2(400, 60)
	ui.add_child(titulo)
	
	# Contenedor clases
	var hbox = HBoxContainer.new()
	hbox.position = Vector2(140, 200)
	hbox.size = Vector2(1000, 400)
	hbox.add_theme_constant_override("separation", 60)
	ui.add_child(hbox)
	
	_crear_clase(hbox, "Caballero", Color(0.8, 0.3, 0.3), true)
	_crear_clase(hbox, "Mago", Color(0.3, 0.3, 0.8), false)
	_crear_clase(hbox, "Arquero", Color(0.3, 0.7, 0.3), false)

func _crear_clase(parent, nombre, color, disponible):
	var vbox = VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(200, 300)
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	vbox.add_theme_constant_override("separation", 10)
	parent.add_child(vbox)
	
	var rect = ColorRect.new()
	rect.color = color
	rect.custom_minimum_size = Vector2(180, 200)
	vbox.add_child(rect)
	
	var label = Label.new()
	label.text = nombre
	label.add_theme_font_size_override("font_size", 20)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(label)
	
	var boton = Button.new()
	if disponible:
		boton.text = "Seleccionar"
		boton.pressed.connect(_on_clase_pressed.bind(nombre.to_lower()))
	else:
		boton.text = "Próximamente"
		boton.disabled = true
	vbox.add_child(boton)

func _on_clase_pressed(clase):
	GameData.clase_seleccionada = clase
	get_tree().change_scene_to_file("res://world/mundo.tscn")
