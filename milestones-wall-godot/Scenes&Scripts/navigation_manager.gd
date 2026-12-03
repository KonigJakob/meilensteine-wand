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
			
	if get_viewport().gui_get_focus_owner() != null:
		if (get_viewport().gui_get_focus_owner().block_pos.x == 10 or 
			get_viewport().gui_get_focus_owner().block_pos.x == 0 or
			get_viewport().gui_get_focus_owner().block_pos.y == 5 or
			get_viewport().gui_get_focus_owner().block_pos.y == 0):
				var edge_block = get_viewport().gui_get_focus_owner()
				if (Input.is_action_just_pressed("ui_up") or 
					Input.is_action_just_pressed("ui_down") or 
					Input.is_action_just_pressed("ui_left") or
					Input.is_action_just_pressed("ui_right")):
						edge_block.grab_focus.call_deferred()
		
	pass
	
func _set_up_block_navigation() -> void:
	var dirs := {
		SIDE_LEFT: Vector2i(-1, 0),
		SIDE_RIGHT: Vector2i(1, 0),
		SIDE_TOP: Vector2i(0, -1),
		SIDE_BOTTOM: Vector2i(0, 1),
	}

	for b in blocks_grid.blocks:
		for side in dirs:
			var neighbor_pos: Vector2i = b.block_pos + dirs[side]
			if blocks_grid.blocks_by_position.has(neighbor_pos):
				var neighbor = blocks_grid.blocks_by_position[neighbor_pos]
				b.set_focus_neighbor(side, b.get_path_to(neighbor))
