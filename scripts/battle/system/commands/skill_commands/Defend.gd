class_name Defend extends BattleCommand

func create_target_strategy():
	targeting_strategy = NoneTargetginStrategy.new()
	
func execute_action(context: BattleContext):
	actor.add_status(DefendStatus.new(1))
	print("%s is applied DefendStatus for %d turn" % [actor.player_name,1])
