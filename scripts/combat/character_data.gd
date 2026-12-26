class_name CharacterData extends Resource

@export var id: StringName
@export var display_name: String
@export var alternate := false  ## shown in the second colour scheme: teal becomes gold, navy becomes red
@export var health: int
@export var walk_speed: int
@export var back_speed: int
@export var jump_velocity: Vector2i
@export var gravity: int
@export var hurtbox_stand: Rect2i
@export var hurtbox_crouch: Rect2i
@export var hurtbox_air: Rect2i
@export var attacks: Dictionary[StringName, AttackData]
