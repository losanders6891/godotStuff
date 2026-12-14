extends TextureButton

@export var enemynum: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if (EnemyStats.enemies.size() - 1) < enemynum:
		visible = false
	BattleFuncs.attacktarget = -1
	pressed.connect(_button_pressed)

func _button_pressed():
	if BattleFuncs.battlestate == "targetting":
		BattleFuncs.attacktarget = enemynum
		
func _process(_delta: float) -> void:
	if visible == true:
		if EnemyStats.enemies[enemynum-1]["health"] <= 0:
			visible = false;
