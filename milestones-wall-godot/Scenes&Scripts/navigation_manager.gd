extends Node
@onready var blocks_grid = $"../BlockGrid"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_set_up_block_navigation()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if get_viewport().gui_get_focus_owner() == null:
		if (Input.is_action_just_pressed("ui_up") or 
		Input.is_action_just_pressed("ui_down") or 
		Input.is_action_just_pressed("ui_left") or
		Input.is_action_just_pressed("ui_right")):
			blocks_grid.blocks[0].grab_focus.call_deferred()
		
	pass
	
func _set_up_block_navigation() -> void:
	for b in blocks_grid.blocks:
		if b.block_pos.x == 0 or b.block_pos.x == blocks_grid.columns:
			print(b.block_pos)
			continue
		else:
			print(b.block_pos)
			b.set_focus_neighbor(SIDE_LEFT,blocks_grid.blocks_by_position[b.block_pos+Vector2i(-1,0)].get_path())
	pass
