extends Button

var properties
var is_paused = true
var overworld = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(_button_pressed)
	print("created")

func _button_pressed():
	if is_paused == true && overworld == false:
		print(properties["damage"])
		if properties["target"] == 0:
			PartyStats.mainCharacterStats["Health"] += properties["damage"]
			BattleLogue.currentText = "Your " + properties["name"] + " healed " + str(properties["damage"]) + " HP."
		elif properties["target"] == 1:
			EnemyStats.enemyOneStats["Health"] += properties["damage"]
			BattleLogue.currentText = "Your " + properties["name"] + " dealt " + str(abs(properties["damage"])) + " damage."
		PartyStats.playerInventory.remove_at(properties["pos"])
		PartyStats.item_pos -= 1
		for i in PartyStats.playerInventory:
			if i["pos"] > properties["pos"]:
				i["pos"] -= 1
				print(i["pos"])
		queue_free()
		BattleFuncs._is_dead();
		await(BattleFuncs._enemy_turn())
		BattleFuncs._is_dead();
	elif overworld == true && is_paused == true:
		print("pressed")
