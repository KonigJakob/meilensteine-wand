extends Node
@export var blocks_grid : BlockGrid
var block_size_x : int 
var dirs := {
		SIDE_LEFT: Vector2i(-1, 0),
		SIDE_RIGHT: Vector2i(1, 0),
		SIDE_TOP: Vector2i(0, -1),
		SIDE_BOTTOM: Vector2i(0, 1),
	}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_set_up_block_navigation()
	var first_block : BlockData = blocks_grid.get_child(0)
	block_size_x = first_block.size.x
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_left"):
		scroll_blocks(dirs[SIDE_RIGHT])
	if Input.is_action_just_pressed("ui_right"):
		scroll_blocks(dirs[SIDE_LEFT])
	if get_viewport().gui_get_focus_owner() == null:
		if (Input.is_action_just_pressed("ui_up") or 
		Input.is_action_just_pressed("ui_down") or 
		Input.is_action_just_pressed("ui_left") or
		Input.is_action_just_pressed("ui_right")):
			blocks_grid.blocks[0].grab_focus.call_deferred()
	
func _set_up_block_navigation() -> void:
	
	for b in blocks_grid.blocks:
		for side in dirs:
			var neighbor_pos: Vector2i = b.block_pos + dirs[side]
			if blocks_grid.blocks_by_position.has(neighbor_pos):
				var neighbor = blocks_grid.blocks_by_position[neighbor_pos]
				b.set_focus_neighbor(side, b.get_path_to(neighbor))
			else:
				b.set_focus_neighbor(side, b.get_path_to(b))
				
func scroll_blocks(direction:Vector2) -> void:
	blocks_grid.position += direction * Vector2(block_size_x, 0)
	
	pass
