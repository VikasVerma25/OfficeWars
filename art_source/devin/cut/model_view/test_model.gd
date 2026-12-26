extends SceneTree
## Every pose of the rigged fighter stands on the floor, and punches reach their target.

func _initialize() -> void:
	var bad := 0
	var own: Dictionary = FighterView.OWN_POSES[&"developer"]
	for id: StringName in own:
		if not FighterView.POSES.has(id):
			bad += 1
			print("FAIL unknown pose ", id)
	var figure := ModelFigure.new(&"developer", func(m: StandardMaterial3D) -> StandardMaterial3D: return m)
	root.add_child(figure)
	var bones: Skeleton3D = figure.find_children("*", "Skeleton3D", true, false)[0]
	for id: StringName in FighterView.POSES:
		var pose: Array[float] = []
		pose.assign(own.get(id, FighterView.POSES[id]))
		figure.apply(pose, FighterView.TWISTS.get(id, FighterView.GUARD_TWIST), 0.0, 1)
		var low := INF
		for i in bones.get_bone_count():
			low = minf(low, bones.get_bone_global_pose(i).origin.y if bones.get_bone_name(i) != "Root" else INF)
		var hand := bones.get_bone_global_pose(bones.find_bone("Hand_L")).origin.z
		if pose.size() != 9 or low < -0.12 or low > 0.2 or (id in [&"light_hit", &"heavy_hit"] and hand < 0.45):
			bad += 1
			print("FAIL ", id, " lowest joint ", low, " hand ", hand)
	print("ok   every pose" if bad == 0 else "%d bad poses" % bad)
	quit(1 if bad else 0)
