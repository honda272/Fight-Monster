extends Control


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://fight_monster.tscn")
	pass 


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://fight_monster_level_2.tscn")
	pass 
