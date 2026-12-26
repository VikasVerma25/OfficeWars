class_name ProjectileData extends Resource

@export var id: StringName
@export var box: Rect2i  ## relative to the projectile
@export var spawn_offset: Vector2i  ## relative to the owner's feet, facing right
@export var velocity: Vector2i
@export var arm_frames: int  ## harmless until this age
@export var lifetime: int
@export var hit: HitData
