extends Area2D

const SPEED = 350.0
const DAMAGE = 20

func _ready() -> void:
	area_entered.connect(_on_area_entered)

func _process(delta: float) -> void:
	position.x += SPEED * delta
	if position.x > 1200:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("zombies"):
		area.take_damage(DAMAGE)
		queue_free()
