extends Node2D

var markers = []

func _ready() -> void:
	markers = get_tree().get_nodes_in_group("Markers")


func sdanger(wallp: Vector2) -> void:
	for marker in markers:
		var distance = marker.global_position.distance_to(wallp)

		var danger = 0.0

		if distance <= 50:
			danger = 1.0
		elif distance <= 100:
			danger = 0.7
		elif distance <= 150:
			danger = 0.4
		elif distance <= 200:
			danger = 0.1

		marker.dv += danger
func target():
	var t = null
	var _min = null
	for marker in markers:
		if _min == null:
			t = marker
			_min = marker.dv
		elif marker.dv < _min:
			t = marker
			_min = marker.dv
	return t
	
		
			
