extends VBoxContainer

@onready var text_edit: TextEdit = $TextEdit


func _on_bold_pressed() -> void:
	if Input.is_action_pressed("Alt"): return
	
	text_edit.grab_focus()
	
	var bbcode_begin: String = "[b]"
	var bbcode_end: String = "[/b]"
	
	var selection_origin: Vector2i = Vector2i(text_edit.get_selection_origin_line(), text_edit.get_selection_origin_column())
	var caret_position: Vector2i = Vector2(text_edit.get_caret_line(), text_edit.get_caret_column())
	
	if selection_origin < caret_position:
		text_edit.insert_text(bbcode_begin, selection_origin.x, selection_origin.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y + 3)
		else: text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y)
		text_edit.set_caret_column(caret_position.y - 1)
	
	else: 
		text_edit.insert_text(bbcode_begin, caret_position.x, caret_position.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y + 3)
		else: text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y)


func _on_italics_pressed() -> void:
	if Input.is_action_pressed("Alt"): return
	
	text_edit.grab_focus()
	
	var bbcode_begin: String = "[i]"
	var bbcode_end: String = "[/i]"
	
	var selection_origin: Vector2i = Vector2i(text_edit.get_selection_origin_line(), text_edit.get_selection_origin_column())
	var caret_position: Vector2i = Vector2(text_edit.get_caret_line(), text_edit.get_caret_column())
	
	if selection_origin < caret_position:
		text_edit.insert_text(bbcode_begin, selection_origin.x, selection_origin.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y + 3)
		else: text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y)
		text_edit.set_caret_column(caret_position.y - 1)
	
	else: 
		text_edit.insert_text(bbcode_begin, caret_position.x, caret_position.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y + 3)
		else: text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y)


func _on_underline_pressed() -> void:
	if Input.is_action_pressed("Alt"): return
	
	text_edit.grab_focus()
	
	var bbcode_begin: String = "[u]"
	var bbcode_end: String = "[/u]"
	
	var selection_origin: Vector2i = Vector2i(text_edit.get_selection_origin_line(), text_edit.get_selection_origin_column())
	var caret_position: Vector2i = Vector2(text_edit.get_caret_line(), text_edit.get_caret_column())
	
	if selection_origin < caret_position:
		text_edit.insert_text(bbcode_begin, selection_origin.x, selection_origin.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y + 3)
		else: text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y)
		text_edit.set_caret_column(caret_position.y - 1)
	
	else: 
		text_edit.insert_text(bbcode_begin, caret_position.x, caret_position.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y + 3)
		else: text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y)


func _on_size_value_changed(value: float) -> void:
	if Input.is_action_pressed("Alt"): return
	
	var bbcode_begin: String = "[font_size=" + str(value) + "]"
	var bbcode_end: String = "[/font_size]"
	
	var selection_origin: Vector2i = Vector2i(text_edit.get_selection_origin_line(), text_edit.get_selection_origin_column())
	var caret_position: Vector2i = Vector2(text_edit.get_caret_line(), text_edit.get_caret_column())
	
	if selection_origin < caret_position:
		text_edit.insert_text(bbcode_begin, selection_origin.x, selection_origin.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y + bbcode_begin.length())
		else: text_edit.insert_text(bbcode_end, caret_position.x, caret_position.y)
		text_edit.set_caret_column(caret_position.y - 1)
	
	else: 
		text_edit.insert_text(bbcode_begin, caret_position.x, caret_position.y)
		if (text_edit.text.ends_with(bbcode_begin) or !text_edit.text.ends_with(bbcode_end)) and caret_position.x == selection_origin.x : text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y + bbcode_begin.length())
		else: text_edit.insert_text(bbcode_end, selection_origin.x, selection_origin.y)
