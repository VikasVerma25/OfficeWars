class_name AttackData extends Resource

@export var id: StringName
@export var startup: int
@export var active: int
@export var recovery: int
@export var box: Rect2i  ## relative to the feet, facing right
@export var hit: HitData  ## null for moves that only spawn something
@export var projectile: ProjectileData  ## spawned on the first active frame
@export var lunge: int  ## initial forward speed, slowed by friction
@export var cancel_into: Array[StringName]
@export var cancel_to: int  ## last frame a cancel is allowed; cancels also need contact


func total() -> int:
	return startup + active + recovery


func is_throw() -> bool:
	return hit != null and hit.height == HitData.Height.THROW
