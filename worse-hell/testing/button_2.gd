extends Button





func _pressed() -> void:
	print("used")
	get_parent().get_parent().get_parent().queue_free()
