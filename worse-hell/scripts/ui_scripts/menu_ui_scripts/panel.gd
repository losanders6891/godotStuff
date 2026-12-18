extends Panel




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if not Rect2(Vector2(),size).has_point(get_local_mouse_position()):
			queue_free()
