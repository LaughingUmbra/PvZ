extends Area2D

const SPEED = 35.0
var hp: int = 100
var target_plant: Area2D = null
var eat_timer: float = 0.0

func _ready() -> void:
	add_to_group("zombies")
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _process(delta: float) -> void:
	if is_instance_valid(target_plant):
		eat_timer -= delta
		if eat_timer <= 0.0:
			target_plant.take_damage(25)
			eat_timer = 1.0
	else:
		target_plant = null
		position.x -= SPEED * delta

	if position.x < 100:
		get_tree().reload_current_scene()

func take_damage(amount: int) -> void:
	hp -= amount
	if hp <= 0:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("plants") and target_plant == null:
		target_plant = area

func _on_area_exited(area: Area2D) -> void:
	if area == target_plant:
		target_plant = null
