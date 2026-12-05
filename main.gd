extends Node2D

const ROWS = 5
const COLS = 9
const CELL_SIZE = Vector2(80, 90)
const GRID_OFFSET = Vector2(120, 80)

@export var plant_scene: PackedScene
@export var zombie_scene: PackedScene

var sun: int = 150
var grid := {}
var spawn_timer: float = 3.0
var sun_timer: float = 1.0

func _ready() -> void:
	queue_redraw()

func _process(delta: float) -> void:
	sun_timer -= delta
	if sun_timer <= 0.0:
		sun += 10
		sun_timer = 1.0
		queue_redraw()

	spawn_timer -= delta
	if spawn_timer <= 0.0:
		spawn_zombie()
		spawn_timer = 3.0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var local_pos = event.position - GRID_OFFSET
		var cell = Vector2i(floor(local_pos.x / CELL_SIZE.x), floor(local_pos.y / CELL_SIZE.y))

		if cell.x >= 0 and cell.x < COLS and cell.y >= 0 and cell.y < ROWS:
			try_plant(cell)

func try_plant(cell: Vector2i) -> void:
	if grid.has(cell) or sun < 50:
		return
	sun -= 50
	queue_redraw()
	var plant = plant_scene.instantiate()
	plant.position = GRID_OFFSET + Vector2(cell) * CELL_SIZE + CELL_SIZE * 0.5
	add_child(plant)
	grid[cell] = plant
	plant.tree_exited.connect(func(): grid.erase(cell))

func spawn_zombie() -> void:
	var row = randi() % ROWS
	var zombie = zombie_scene.instantiate()
	zombie.position = Vector2(GRID_OFFSET.x + COLS * CELL_SIZE.x + 40, GRID_OFFSET.y + row * CELL_SIZE.y + CELL_SIZE.y * 0.5)
	add_child(zombie)

func _draw() -> void:
	for r in range(ROWS):
		for c in range(COLS):
			var rect = Rect2(GRID_OFFSET + Vector2(c, r) * CELL_SIZE, CELL_SIZE)
			var color = Color(0.2, 0.55, 0.2) if (r + c) % 2 == 0 else Color(0.18, 0.5, 0.18)
			draw_rect(rect, color)
	draw_string(ThemeDB.fallback_font, Vector2(20, 40), "Sun: " + str(sun) + " (Click tile to plant - 50 Sun)", HORIZONTAL_ALIGNMENT_LEFT, -1, 20)
