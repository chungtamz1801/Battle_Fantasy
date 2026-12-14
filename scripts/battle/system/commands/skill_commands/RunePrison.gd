class_name RunePrison extends BattleCommand

var radius = 200

func create_target_strategy():
	targeting_strategy = SingleCircleTargetingStrategy.new(radius,actor.position,TargetMode.ENEMY)
	
func execute_action(context: BattleContext):
	var target := targeting_strategy.convert_target_into_player()
	target.add_status(Unmove.new(1))
	print("Appy unmove on %s for %d turns" % [target.player_name,1])
