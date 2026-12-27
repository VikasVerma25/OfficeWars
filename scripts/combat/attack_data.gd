class_name AttackData extends Resource

@export var id: StringName
@export var startup: int
@export var active: int
@export var recovery: int
@export var box: Rect2i  ## relative to the feet, facing right
@export var hit: HitData  ## null for moves that only spawn something
@export var projectile: ProjectileData  ## spawned on the first active frame
@export var rehit: int  ## strikes again every this many active frames; 0 for a single strike
@export var lunge: int  ## initial forward speed, slowed by friction
@export var cancel_into: Array[StringName]
@export var title: String  ## announced on screen, for ultimates
@export var cost: int  ## power meter spent
@export var freeze: int  ## both fighters hold still this long at the start
@export var cinematic: int  ## a clean hit plays a scene this long, and `hit` lands at its end
@export var beats: Array[Vector2i]  ## (frame, damage) during the scene
@export var cancel_to: int  ## last frame a cancel is allowed; cancels also need contact


func total() -> int:
	return startup + active + recovery


func is_throw() -> bool:
	return hit != null and hit.height == HitData.Height.THROW
