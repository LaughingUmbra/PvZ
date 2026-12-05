extends Area2D

@export var pea_scene: PackedScene
var hp: int = 100
var shoot_timer: float = 1.5

func _ready() -> void:
	add_to_group("plants")

func _process(delta: float) -> void:
	shoot_timer -= delta
	if shoot_timer <= 0.0:
		shoot()
		shoot_timer = 1.5

func shoot() -> void:
	var pea = pea_scene.instantiate()
	pea.global_position = global_position + Vector2(25, 0)
	get_parent().add_child(pea)

func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		queue_free()
