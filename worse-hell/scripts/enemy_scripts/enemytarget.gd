extends TextureButton

@export var enemynum: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	BattleFuncs.attacktarget = -1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.pressed.connect(_button_pressed)
	
func _button_pressed():
	if BattleFuncs.battlestate == "targetting":
		BattleFuncs.attacktarget = enemynum
