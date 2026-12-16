class_name BattleLogue extends Label

static var currentText: String;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	currentText = "if you can read this the code's broken"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	text = currentText;
