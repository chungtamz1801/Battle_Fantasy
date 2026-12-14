class_name Cast extends ShapeCast2D 

#signal hit(target: Player)
#signal finished

#var speed: float = 500.0
#var max_distance: float
#var sprite: Sprite2D

#var direction: Vector2
#var traveled_distance: float = 0.0
#var is_finished: bool = false
var team_type: int

func setup(actor: Player, p_target_position: Vector2, p_size: float):
	for player in actor.team.get_all_player():
		add_exception(player)
	team_type = actor.team.team_type
	global_position = actor.global_position
	target_position = to_local(p_target_position)
	var circle =  CircleShape2D.new()
	circle.radius = p_size
	shape = circle
	collide_with_bodies = true
	collision_mask = 1
	max_results = 32
	force_shapecast_update()
	
#func _physics_process(delta: float) -> void:
	#if is_finished:
		#return
#
	#var movement := direction * speed * delta
#
	#target_position = movement
	#force_shapecast_update()
#
	#_check_colliding()
	#
	#global_position += movement
	#traveled_distance += movement.length()
	#
	#if traveled_distance >= max_distance:
		#destroy()	
		
func shot() -> Array[Player]:
	var result: Array[Player] = []
	#if is_finished:
		#return
#
	#if is_colliding():
		#for i in range(get_collision_count()):
			#var target = get_collider(i)
			#if target is Player:
				#hit.emit(target)
				#if not throughable:
					#destroy()
	if is_colliding():
		for i in range(get_collision_count()):
			var target = get_collider(i)
			if target is Player:
				result.append(target)
				#hit.emit(target)
				#if not throughable:
					#destroy()
	result.sort_custom(func(a: Player, b: Player):
		var dir := target_position.normalized()

		var dist_a := (a.global_position - global_position).dot(dir)
		var dist_b := (b.global_position - global_position).dot(dir)

		return dist_a < dist_b
	)
	
	return result
		
func destroy() -> void:
	#if is_finished:
		#return
#
	#is_finished = true
	#finished.emit()
	queue_free()
