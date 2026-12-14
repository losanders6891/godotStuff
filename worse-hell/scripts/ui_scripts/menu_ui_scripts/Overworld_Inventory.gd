extends ItemList
var current_inv = []
var paused = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()

func sort():
	pass
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("menu") or Input.is_action_just_pressed("inventory"):
		update()

func update():
	for i in PartyStats.playerInventory:
		if i not in current_inv:
			var idx = add_item(i["name"],preload("res://sprites/misc/icon.svg"),true)
			set_item_text(idx,"")
			set_item_tooltip(idx,i["name"])
			item_clicked.connect(displayMenu())
			current_inv.append(i)
	for x in range(current_inv.size()):
		if current_inv[x] not in PartyStats.playerInventory:
			current_inv.remove_at(x)
			remove_item(x)
func displayMenu():
	print("activated")
