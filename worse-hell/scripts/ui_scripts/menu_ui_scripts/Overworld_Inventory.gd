extends HFlowContainer
var current_inv = []
const itembutton = preload("res://scenes/uiscenes/ItemButton.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()
#TODO 
func sort():
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if current_inv != PartyStats.playerInventory:
		update()
	if Input.is_action_just_pressed("inventory"):
		pause()



func pause():
	visible = true
	for i in get_children():
		if i.has_method("pause"):
			i.pause(true)
func update():
	get_children().clear()
	current_inv = PartyStats.playerInventory
	for i in PartyStats.playerInventory:
		var item = itembutton.instantiate();
		item.custom_maximum_size = Vector2(100, 50)
		item.text = i["name"]
		add_child(item);
		item.owner = get_tree().edited_scene_root;
		item.properties = i
		i.is_paused = false
		i.overworld = true
