extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
const SPEED = 250

func _ready() -> void:
	collision_layer = 0
	var m = pick_marker()
	if m == null:
		queue_free()
		return
	$NavigationAgent2D.target_position = m.global_position
	


func pick_marker():
	var markers = get_tree().get_nodes_in_group("Markers")
	markers.sort_custom(func(a, b): return a.dv < b.dv)
	var safe = markers.slice(0, 5)
	safe.shuffle()
	var map = get_world_2d().navigation_map
	for m in safe:
		var path = NavigationServer2D.map_get_path(map, global_position, m.global_position, true)
		if path.size() > 0 and path[-1].distance_to(m.global_position) < 10.0:
			return m
	return null


func _physics_process(delta: float) -> void:
	if $NavigationAgent2D.is_navigation_finished():
		velocity = Vector2.ZERO
		$CPUParticles2D.emitting = false
		modulate.a -= 0.1
		if modulate.a <= 0.0:
			queue_free()
		return

	var direction = global_position.direction_to($NavigationAgent2D.get_next_path_position())
	velocity = direction * SPEED
	move_and_slide()
	
	update_animation()
	$CPUParticles2D.emitting = get_real_velocity().length() > 20


func update_animation() :
	if velocity.length() < 1:
		return

	if abs(velocity.x) > abs(velocity.y):
		if velocity.x > 0:
			anim.play("right")
		else:
			anim.play("left")
	else:
		if velocity.y > 0:
			anim.play("down")
		else:
			anim.play("up")
