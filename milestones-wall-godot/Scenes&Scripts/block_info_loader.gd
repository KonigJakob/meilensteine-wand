extends Node

signal blocks_loaded

var block = preload("res://Scenes&Scripts/block.tscn")

var block_info_filepath : String = "res://Assets/Info_Files/meilensteine_blocks.json"
var block_images_folder_path : String = "res://Asetts/Textures/Block_Icons"
var placeholder_image : String = "res://Assets/Textures/Blocks_Selected.jpg"
var number_of_blocks : int

var block_array: Array = []

func _ready():
	block_array = load_blocks()

func _process(_delta):
	#if Input.is_action_pressed("exit"):
	#	#save_on_exit()
	#	block_array.clear()
	#	get_tree().quit()
	pass
		
func load_blocks() -> Array:
	#var guests_w_images
	var blocks
	var loaded_blocks = []
	#Load guests info, instantiate the scenes and save them in an array
	if load_block_json():
		blocks = load_block_json()
		for b in blocks:
			var _block_instance = block.instantiate()
			_block_instance.block_id = blocks[b]["block_id"]
			_block_instance.block_year = blocks[b]["block_year"]
			_block_instance.block_name = blocks[b]["block_name"]
			_block_instance.block_developer = blocks[b]["block_developer"]
			_block_instance.block_icon = blocks[b]["block_icon"]
			_block_instance.block_info_de = replace_unicode_characters(blocks[b]["block_info_de"])
			_block_instance.block_info_en = replace_unicode_characters(blocks[b]["block_info_en"])
			_block_instance.update_block_info()
			loaded_blocks.append(_block_instance)
			number_of_blocks += 1
	else: 
		print("Couldn't load blocks.")
	blocks_loaded.emit()
	print("blocks loaded")
	return loaded_blocks

func load_images_from_folder(folder_path : String, file_paths : bool) -> Array:
	var loaded_images = []
	var dir = DirAccess.open(folder_path)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				print("Found directory: " + file_name)
			else:
				print("Found file: " + file_name)
				if file_paths:
					loaded_images.append("user://FamousGuests_Resources/Images/" + file_name)
				else:
					var ext = file_name.get_extension()
					if ext == "png" || "jpg" || "webp" || "jpeg":
						var image = Image.new()
						var error = image.load("user://FamousGuests_Resources/Images/" + file_name)
						if error:
							print("Couldn't load image.")
						else:
							loaded_images.append(error)
							print(loaded_images)
					else: 
						print("No images found.")
			file_name = dir.get_next()
		dir.list_dir_end()
	else:
		print("An error occurred when trying to access the path.")
	return loaded_images

func load_block_json():
	if FileAccess.file_exists(block_info_filepath):
		var file = FileAccess.open(block_info_filepath, FileAccess.READ)
		var json = JSON.new()
		var error = json.parse(file.get_as_text())
		if error == OK:
			var saved_data = json.data
			if typeof(saved_data) == TYPE_DICTIONARY:
				#print(saved_data) # Prints dictionary
				number_of_blocks = saved_data.size()
				return(saved_data)
			else:
				print("Unexpected data")
		else:
			print("JSON Parse Error: ", json.get_error_message(), " in ", file.get_as_text(), " at line ", json.get_error_line())
	else:
		print("File does not exist!")

func save_on_exit():
	var file
	if !FileAccess.file_exists(block_info_filepath):
		pass
	else:
		file = FileAccess.open(block_info_filepath, FileAccess.READ_WRITE)
		file.seek_end(-2)
		file.store_string("}")
		print(file.get_path_absolute())
		file = null

func add_block(block_info : String) -> void:
	if FileAccess.file_exists(block_info_filepath):
		var file = FileAccess.open(block_info_filepath, FileAccess.READ_WRITE)
		file.seek_end(-2)
		file.store_string(",")
		var block_info_trimmed = block_info.trim_prefix("{").trim_suffix("}")
		file.store_string(block_info_trimmed)
		file.store_string("}")
		file = null
	else:
		print("Block file does not exist!")

func block_image_as_texture(path : String) -> ImageTexture:
	var image = Image.new()
	var loaded_texture
	if path.is_absolute_path():
		var error = image.load(path)
		if error:
			print("Couldn't load image: " + path)
			print(error)
		else:
			loaded_texture = ImageTexture.create_from_image(image)
	return loaded_texture

func replace_unicode_characters(string_to_replace : String) -> String:
	var characters_to_replace = ["[&auml;]","[&uuml;]","[&ouml;]","[&Ouml;]","[&Auml;]","[&Uuml;]","[&szlig;]"]
	for c in characters_to_replace:
		if string_to_replace.contains(c):
			var s : String
			if c == "[&auml;]":
				s = string_to_replace.replace(c, "ä")
			elif c == "[&Auml;]":
				s = string_to_replace.replace(c, "Ä")
			elif c == "[&uuml;]":
				s = string_to_replace.replace(c, "ü")
			elif c == "[&Uuml;]":
				s = string_to_replace.replace(c, "Ü")
			elif c == "[&ouml;]":
				s = string_to_replace.replace(c, "ö")
			elif c == "[&Ouml;]":
				s = string_to_replace.replace(c, "Ö")
			elif c == "[&szlig;]":
				s = string_to_replace.replace(c, "ß")
			string_to_replace = s
	return string_to_replace
