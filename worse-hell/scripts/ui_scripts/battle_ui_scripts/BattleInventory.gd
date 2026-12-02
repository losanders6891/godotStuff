extends HFlowContainer

const itembutton = preload("res://scenes/uiscenes/ItemButton.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in PartyStats.playerInventory:
		if i["battle_item"] == true:
			var item = itembutton.instantiate();
			item.custom_maximum_size = Vector2(150, 100)
			item.text = i["name"]
			add_child(item);
			item.owner = get_tree().edited_scene_root;
			item.properties = i
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
