class_name DamageCalculator

func calculate_physical_damage(value: float, actor: Player, target:Player) -> int:
	return actor.avatar.ATK * value - target.avatar.DEF
	
