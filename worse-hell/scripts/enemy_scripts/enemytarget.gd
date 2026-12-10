extends TextureButton

@export var enemynum: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	BattleFuncs.attacktarget = -1
	pressed.connect(_button_pressed)

func _button_pressed():
	if BattleFuncs.battlestate == "targetting":
		BattleFuncs.attacktarget = enemynum
