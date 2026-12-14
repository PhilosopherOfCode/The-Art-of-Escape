extends CharacterBody2D

@onready var goal = $"../MarkerManager/Marker54"
@onready var anim = $AnimatedSprite2D
@onready var previous_position = global_position
var decoy = preload("res://Scenes/sprinter_2.tscn")
var lev = 1
var rc = 0
const SPEED = 250
var tpu = false
var tping = false

const STUCK_THRESHOLD = 15
var traped = false
var stuck_time = 0.0
signal trapped

func _ready() -> void:
	$NavigationAgent2D.target_position = goal.global_position


func _physics_process(delta: float) -> void:
	if traped or tping:
		velocity = Vector2.ZERO
		$CPUParticles2D.emitting = false
		return

	check_stuck(delta)

	if $NavigationAgent2D.is_navigation_finished():
		velocity = Vector2.ZERO
		$CPUParticles2D.emitting = false
		return

	var direction = global_position.direction_to($NavigationAgent2D.get_next_path_position())
	velocity = direction * SPEED
	move_and_slide()
	update_animation()
	part()


func check_stuck(delta: float) -> void:
	stuck_time += delta
	if stuck_time >= 1.0:
		stuck_time = 0.0
		var moved = global_position.distance_to(previous_position)
		previous_position = global_position
		if moved < STUCK_THRESHOLD and global_position.distance_to(goal.global_position) > 40:
			set_trapped()


func _on_timer_timeout() -> void:
	traped = true

func part():
	$CPUParticles2D.emitting = get_real_velocity().length() > 20
func update_animation() -> void:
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


func retarg():
	traped = false
	stuck_time = 0
	previous_position = global_position
	$NavigationAgent2D.target_position = goal.global_position
	rc += 1
	if lev == 2 and rc >= 3:
		rc = 0
		spawn_decoy()


func spawn_decoy():
	var newdecoy = decoy.instantiate()
	newdecoy.position = position
	get_parent().add_child(newdecoy)

	var newdecoy2 = decoy.instantiate()
	newdecoy2.position = position
	get_parent().add_child(newdecoy2)


func set_trapped():
	if lev == 3 and not tpu:
		tpu = true
		teleport()
		return
	traped = true
	velocity = Vector2.ZERO
	$CPUParticles2D.emitting = false
	trapped.emit()


func teleport():
	tping = true
	velocity = Vector2.ZERO
	$tparticles.emitting = true
	$Timer.start()
	await $Timer.timeout
	var best = null
	for m in get_tree().get_nodes_in_group("Markers"):
		if best == null or m.dv < best.dv:
			best = m
	global_position = best.global_position
	previous_position = global_position
	stuck_time = 0.0
	get_parent().goal()
	tping = false
	$Timer.start()
	await $Timer.timeout
	$tparticles.emitting = false
