extends Node2D

var wall = preload("res://Scenes/wall.tscn")
var preview = preload("res://Scenes/wall_p.tscn")
var decoy = preload("res://Scenes/sprinter_2.tscn")
var pc = 11
var current_preview
var go = false
var baking = false
var lost = false
var lose_delay = 5
var lose_timer = 0.0
var s_level = 1
var leveling = false
var won = false
func _ready():
	$Sprinter.trapped.connect(level_up)
	current_preview = preview.instantiate()
	add_child(current_preview)
	$LB.pressed.connect(_on_button_pressedL)
	$WB.pressed.connect(_on_button_pressedL)
	$AnimationPlayer.play('fo')
	$Timer.start()
	await $Timer.timeout
	$ColorRect.z_index= 0


	$Label.text = str(pc)
	$NavigationRegion2D.bake_finished.connect(_on_bake_finished)
	



func reset():
	get_tree().reload_current_scene()

func _on_button_pressedL() -> void:
	reset()
func _on_bake_finished():
	if leveling:
		baking = false
		return
	await get_tree().physics_frame
	await get_tree().physics_frame
	if leveling:
		baking = false
		return

	goal()
	baking = false


func goal():
	var tar = $MarkerManager.target($Sprinter)
	
	if tar == null:
		$Sprinter.set_trapped()
	else:
		$Sprinter.goal = tar
		$Sprinter.retarg()


func level_up():
	if leveling or lost or won:
		return
	if s_level >= 3:
		won = true
		go = true
		$Theme.stop()
		$Scream.play()
		$Fade2.z_index = 30
		return
	leveling = true
	$Scream.play()
	$Wfade.z_index = 100
	for w in get_tree().get_nodes_in_group("placed_walls"):
		w.queue_free()
	for m in get_tree().get_nodes_in_group("Markers"):
		m.dv = 0
	$AnimationPlayer.play("wfade")
	s_level += 1
	$Sprinter.lev = s_level
	$Sprinter.rc = 0
	$Timer.start()
	await $Timer.timeout
	$Wfade.z_index = 0
	pc = 11
	$Label.text = str(pc)


	await get_tree().process_frame
	$NavigationRegion2D.bake_navigation_polygon()
	await $NavigationRegion2D.bake_finished
	await get_tree().physics_frame
	await get_tree().physics_frame
	goal()
	leveling = false
		
		
func _process(delta):
	
	if Input.is_action_just_pressed("click") and not go and not leveling:
		if current_preview.can_place and pc > 0:
			$Placer.play()
			var new_wall = wall.instantiate()
			add_child(new_wall)

			new_wall.global_position = current_preview.global_position
			new_wall.global_rotation = current_preview.global_rotation

			new_wall.add_to_group("placed_walls")
			$MarkerManager.sdanger(new_wall.global_position)
			$NavigationRegion2D.bake_navigation_polygon()
			baking = true
			lose_timer = 0.0
			
			pc = pc - 1
			$Label.text = str(pc)

	
	if pc == 0 and not baking and not go and not $Sprinter.traped:
		lose_timer += delta
		if lose_timer >= lose_delay:
			lost = true
			go = true
			$Fade.z_index = 30
			$LB.disabled = false
			$LB.z_index = 200
			$Theme.stop()
			$Laugh.play()

	if won:
		$Fade2.modulate.a += 0.1
