@tool
extends room_class

func _ready() -> void:
	add_to_group("Hallway")

func remove_walls(past_pos: Dictionary[Vector3i, Node3D]) -> void:
	for i in 4:
		var pos: Vector3i = Vector3i(position.x + directions[i].x, position.y + directions[i].y, position.z + directions[i].z)
		if past_pos.has(pos):
			if past_pos.get(pos).is_in_group("Door") or past_pos.get(pos).is_in_group("Stairs") or past_pos.get(pos).is_in_group("Hallway"):
				walls[i].visible = false
				walls[i].get_child(0).get_child(0).disabled = true
