extends Node2D

# Variable para guardar el color que el niño eligió
var color_actual = Color.WHITE

# Función para cuando el niño toca un botón de color (ej: el rojo)
func _on_boton_rojo_pressed():
	color_actual = Color.RED # Cambia el color activo a rojo

# Función que se activa al tocar una pieza del dibujo
# Nota: La pieza debe tener un Area2D para detectar el toque
func _on_pieza_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.pressed:
		# Aquí cambiamos el color de la pieza seleccionada
		# Usamos "modulate" para teñir la imagen blanca al color elegido
		$PiezaDibujo.modulate = color_actual
