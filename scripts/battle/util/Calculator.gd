class_name Calculator

static func check_is_in_range(center: Vector2, point: Vector2, range: float):
	return center.distance_squared_to(point) <= pow(range,2)
