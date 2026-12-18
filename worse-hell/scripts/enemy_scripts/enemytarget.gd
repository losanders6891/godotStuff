extends TextureButton

@export var enemynum: int
var enemy = EnemyStats.enemies[enemynum]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if (EnemyStats.enemies.size() - 1) < enemynum:
		visible = false
	BattleFuncs.attacktarget = -1
	pressed.connect(_button_pressed)
	self.texture_normal = load(enemy.sprite)
	custom_minimum_size = Vector2(125,150)

func _button_pressed():
	if BattleFuncs.battlestate == "targetting":
		BattleFuncs.attacktarget = enemynum
		
func _process(_delta: float) -> void:
	if visible == true:
		if EnemyStats.enemies[enemynum].hp <= 0:
			visible = false;
