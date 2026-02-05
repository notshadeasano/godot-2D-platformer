extends Area2D

@export var scene_to_load: PackedScene

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("Player"):
		return
	call_deferred("next_level")
	
func next_level():
	get_tree().change_scene_to_packed(scene_to_load)
