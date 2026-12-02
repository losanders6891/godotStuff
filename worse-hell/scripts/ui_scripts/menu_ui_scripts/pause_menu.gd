class_name pause_menu extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false # Replace with function body.
	for i in get_children():
		if i.has_method("pause"):
			i.pause(false)

func _process(_delta: float) -> void:
	if Input.is_action_pressed("menu"):
		pause()

func pause():
	visible = true
	for i in get_children():
		if i.has_method("pause"):
			i.pause(true)
	get_tree().paused = true
