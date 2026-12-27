class_name UltimateView extends Node3D
## The world during an ultimate. Devin's scene is ProductionDeployment; Morgan's chart is here. Everything follows
## the simulation's frame counters, so it freezes, pauses and ends exactly when the fight does.

const GOLD := Color(1, 0.8, 0.25)

var deployment := ProductionDeployment.new()
var _bars: Array[MeshInstance3D] = []
var _arrow := Node3D.new()
var _warming := 10  ## frames left of drawing everything tiny, so the first ultimate doesn't freeze the game


func _ready() -> void:
	add_child(deployment)
	for i in 5:
		_bars.append(_solid(self, BoxMesh.new(), GOLD.darkened(i * 0.07)))
	_solid(_arrow, BoxMesh.new(), Color(0.9, 0.1, 0.12)).scale = Vector3(0.35, 1.6, 0.2)
	var tip := _solid(_arrow, PrismMesh.new(), Color(0.9, 0.1, 0.12))
	tip.scale = Vector3(1.0, 0.7, 0.2)
	tip.position.y = -1.1
	tip.rotation.z = PI
	add_child(_arrow)


## Returns how dark and how corrupted the office should look, both 0 to 1.
func draw(delta: float, sim: CombatSim, views: Array[FighterView], look: float) -> Vector2:
	var by := sim.ultimate_by()
	_arrow.visible = false
	for b in _bars:
		b.visible = false
	if _warming > 0:
		_warming -= 1
		for part: Node3D in [_arrow] + _bars:
			part.visible = true
			part.position = Vector3(0, 1.2, 1)
			part.scale = Vector3.ONE * 0.01
		deployment.warm_up(_warming > 0)
		return Vector2.ZERO
	_arrow.scale = Vector3.ONE
	var mood := deployment.draw(delta, sim, by, views, look)
	if by < 0:
		return mood
	var f := sim.fighters[by]
	var scene := sim.cinematic_by == by
	var foe := views[1 - by].position
	match f.data.id:
		&"developer":
			return mood
		&"project_manager":
			return _review(sim, f, scene, foe)
	push_error("No ultimate scene for '%s'" % f.data.id)
	return Vector2(1, 0)


## A bar chart grows out of the floor each beat, then the red arrow lands on the opponent.
func _review(sim: CombatSim, f: FighterState, scene: bool, foe: Vector3) -> Vector2:
	if not scene:
		return Vector2(1 if f.frame < f.attack.startup + f.attack.active else 0, 0)
	var t := sim.cinematic_frame
	for i in 5:
		var grown := smoothstep(0.0, 10.0, t - i * 20.0)
		var height: float = [0.7, 1.2, 1.7, 2.3, 3.0][i] * grown
		_bars[i].visible = grown > 0.0
		_bars[i].scale = Vector3(0.55, maxf(height, 0.01), 0.4)
		_bars[i].position = Vector3(foe.x + (i - 2) * 0.72 * f.facing, height / 2, -0.8)
	var fall := smoothstep(f.attack.cinematic - 14.0, f.attack.cinematic, t)
	_arrow.visible = t > f.attack.cinematic - 45
	_arrow.position = Vector3(foe.x, lerpf(4.0, 2.2, fall * fall) + foe.y, 0.45)
	return Vector2(1, 0)


func _solid(parent: Node3D, mesh: PrimitiveMesh, color: Color) -> MeshInstance3D:
	var paint := StandardMaterial3D.new()
	paint.albedo_color = color
	paint.emission_enabled = true
	paint.emission = color * 0.1
	mesh.material = paint
	var node := MeshInstance3D.new()
	node.mesh = mesh
	parent.add_child(node)
	return node
