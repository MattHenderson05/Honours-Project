extends Node2D



func _on_wfc_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/drunkard_walk.tscn")


func _on_mst_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/delaunay_mst.tscn")
