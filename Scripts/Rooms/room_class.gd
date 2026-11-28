@tool
class_name room_class extends Node3D

@export var walls: Array [MeshInstance3D]
@export var floors: Array [MeshInstance3D]

var directions: Array = [
	Vector3i.LEFT, Vector3i.RIGHT, Vector3i.FORWARD, Vector3i.BACK, Vector3i.UP, Vector3i.DOWN,
]

func remove_walls(past_pos: Dictionary[Vector3i, Node3D]) -> void:
	for i in 4:
		if past_pos.has(Vector3i(position.x + directions[i].x, position.y + directions[i].y, position.z + directions[i].z)):
			walls[i].visible = false
			walls[i].get_child(0).get_child(0).disabled = true

func remove_walls_and_floors(past_pos: Dictionary[Vector3i, Node3D]) -> void:
	for i in 6:
		var pos: Vector3i = Vector3i(position.x + directions[i].x, position.y + directions[i].y, position.z + directions[i].z)
		if past_pos.has(pos):
			if i < 4:
				walls[i].visible = false
				walls[i].get_child(0).get_child(0).disabled = true
			elif past_pos.get(pos).is_in_group("Room") or past_pos.get(pos).is_in_group("End") or past_pos.get(pos).is_in_group("Spawn") or past_pos.get(pos).is_in_group("Door"):
				floors[i - 4].visible = false
				floors[i - 4].get_child(0).get_child(0).disabled = true
