extends Camera2D

var intensity: float = 0

func _ready() -> void:
	get_parent().OnUpdateHealth.connect(_damage_shake)
	
func _process(delta: float) -> void:
	if intensity > 0:
		intensity = lerpf(intensity, 0, delta * 20) 
		offset = _get_random_offset()

func _damage_shake(health: int):
	intensity = 3
	
func _get_random_offset():
	var x = randf_range(-intensity, intensity)
	var y = randf_range(-intensity, intensity)
	return Vector2(x, y)
