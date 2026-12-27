class_name UltimateView extends Node3D
## The world during an ultimate: one scene for each fighter. Everything follows the simulation's frame counters,
## so it freezes, pauses and ends exactly when the fight does.

var deployment := ProductionDeployment.new()
var review := QuarterlyReview.new()
var _warming := 10  ## frames left of drawing everything tiny, so the first ultimate doesn't freeze the game


func _ready() -> void:
	add_child(deployment)
	add_child(review)


## Returns how dark and how corrupted the office should look, both 0 to 1.
func draw(delta: float, sim: CombatSim, views: Array[FighterView], look: float, alpha: float) -> Vector2:
	if _warming > 0:
		_warming -= 1
		deployment.warm_up(_warming > 0)
		review.warm_up(_warming > 0)
		return Vector2.ZERO
	if sim.hitstop > 0:
		alpha = 0.0  # nothing moves on until the hit has sunk in
	var by := sim.ultimate_by()
	return deployment.draw(delta, sim, by, views, look, alpha).max(review.draw(delta, sim, by, views, look, alpha))
