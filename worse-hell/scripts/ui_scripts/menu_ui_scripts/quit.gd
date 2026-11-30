extends Button
var is_paused = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_button_pressed) # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _button_pressed():
	if !(is_paused == true):
		get_tree().paused = false
		get_tree().quit()
func pause(a: bool):
	is_paused = a
