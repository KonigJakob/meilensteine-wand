extends TextureButton

class_name BlockData

@export var block_id : int = -1
@export var block_year : String = "XXXX"
@export var block_name : String = "Game Title"
@export var block_developer : String = "Developer"
@export var block_info_de : String = "Deutsch"
@export var block_info_en : String = "English"
@export var block_icon : String = "Link to icon"
@export var default_color : Color = Color.WHITE

@export var block_pos : Vector2i = Vector2i(-1, -1)
@export var is_display_case : bool = false

@onready var block_background_color : ColorRect = $Block_Background
@export var block_icon_texture : TextureRect
@export var block_year_label : Label 
@export var block_title_label : Label 

@onready var info_container : VBoxContainer = $VBoxContainer

func _ready() -> void:
	set_up()
	
func set_up() -> void:
	if is_display_case: 
		block_background_color.color = Color.GREEN_YELLOW
		info_container.visible = false
		return
	else:
		block_background_color.color = default_color
		
func update_block_info() -> void: 
	block_title_label.text = block_name
	block_year_label.text = block_year
	pass
	

func _on_focus_entered() -> void:
	block_background_color.color = Color.YELLOW_GREEN
	var tween = get_tree().create_tween()
	tween.tween_property(self,"scale",Vector2(0.75, 0.75),0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self,"scale",Vector2(1, 1),0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)
	pass # Replace with function body.

func _on_focus_exited() -> void:
	if is_display_case: 
		block_background_color.color = Color.GREEN_YELLOW
	
	else: 
		block_background_color.color = default_color
	pass # Replace with function body.


func _on_button_up() -> void:
	pass # Replace with function body.
