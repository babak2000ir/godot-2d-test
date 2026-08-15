extends CharacterBody2D

@export var speed: float = 300.0
@export var speed_increase: float = 20.0
@export var max_speed: float = 2000.0
@export var flash_duration: float = 0.10

var direction := Vector2(1, 1).normalized()
var flash_timer := 0.0

func _physics_process(delta: float) -> void:
	velocity = direction * speed
	var collision = move_and_collide(velocity * delta)
	if collision:
		direction = direction.bounce(collision.get_normal())
		
		var wobble := randf_range(1.0,5.0)
		if randi() % 2 == 0:
			wobble = -wobble
		direction = direction.rotated(deg_to_rad(wobble)).normalized()

		flash_timer = flash_duration
		speed = min(speed + speed_increase, max_speed)
		
	if flash_timer > 0.0:
		flash_timer -= delta
		queue_redraw()
		
func _draw() -> void:
	draw_circle(Vector2.ZERO, 15, Color(0.0, 0.114, 0.949, 1.0))
	if flash_timer > 0.0:
		draw_circle(Vector2.ZERO, 15, Color(1.0, 0.702, 0.0, 1.0), false, 3.0)
