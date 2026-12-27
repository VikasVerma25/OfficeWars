class_name HitData extends Resource
## What happens when a strike, throw, projectile or expiring status connects.
## Distances are millimetres, durations are frames (60 per second).

enum Height { MID, LOW, OVERHEAD, THROW }

@export var height: Height
@export var damage: int
@export var hitstun: int
@export var blockstun: int
@export var hitstop: int
@export var knockback: Vector2i
@export var launches: bool
@export var status: StatusData
@export var hurry: int  ## frames taken off a countdown the victim already carries
