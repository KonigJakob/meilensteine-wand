extends TextureButton

class_name BlockData


@export var block_year : String = "XXXX"
@export var block_name : String = "Game Title"
@export var block_id : int = -1
@export var default_color : Color = Color.WHITE

@export var block_pos : Vector2i = Vector2i(-1, -1)
@export var is_display_case : bool = false

@onready var block_background_color : ColorRect = $Block_Background
@onready var block_texture : TextureRect = $VBoxContainer/Block_Texture
@onready var year_label : Label = $VBoxContainer/Block_Year
@onready var block_title_label : Label = $VBoxContainer/Block_Title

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
	
	if block_year != "" and block_name != "":
		year_label.text = block_year
		block_title_label.text = block_name
	else:
		print("Check the lables of Block " + str(block_pos))
		return
		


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
