extends HFlowContainer
var current_inv = []
var inv_ids = []
const itembutton = preload("res://scenes/uiscenes/ItemButton.tscn")
var paused = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()
#TODO 
func sort():
	pass
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("menu") or Input.is_action_just_pressed("inventory"):
		update()

func pause(a : bool):
	for i in get_children():
		if i.has_method("pause"):
			i.pause(a)
func update():
	for i in PartyStats.playerInventory:
		if i not in current_inv:
			var item = itembutton.instantiate();
			item.text = i["name"]
			add_child(item);
			current_inv.append(i)
			inv_ids.append(item)
			item.owner = get_tree().edited_scene_root;
			item.properties = i
			item.is_paused = false
	for x in range(current_inv.size()):
		if current_inv[x] not in PartyStats.playerInventory:
			current_inv.remove_at(x)
			inv_ids[x].queue_free()
			inv_ids.remove_at(x)
