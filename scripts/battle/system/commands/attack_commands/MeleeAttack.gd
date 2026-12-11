extends BattleCommand

class_name MeleeAttack

var range: int = 70

func create_target_strategy():
	targeting_strategy = SingleCircleTargetingStrategy.new(range, actor.global_position, TargetMode.ENEMY)

func execute_action(context:BattleContext):
	var target := targeting_strategy.convert_target_into_player()
	target.set_current_HP(CombatEngine.calculate_health_after_taking_pdamage(100.0,actor,target))
	print("Current HP of %s: %d" % [target.player_name,target.avatar.Current_HP])
