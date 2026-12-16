class_name pause_button extends Button
var is_paused = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_button_pressed) # Replace with function body.

func _button_pressed():
	if is_paused == true:
		get_parent().get_parent().get_parent().get_parent().get_parent().visible = false
		get_tree().paused = false
	
func pause(a: bool):
	is_paused = a
