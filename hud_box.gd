extends Panel

@onready var ball: CharacterBody2D = get_node("../Ball")
@onready var speed_label: Label = $SpeedLabel
@onready var direction_label: Label = $DirectionLabel
@onready var arrow: Node2D = $Arrow

# Called when the node enters the scene tree for the first time.
func _process(_delta: float) -> void:
	speed_label.text = "Speed: %d px/s" % int(ball.speed)
	direction_label.text = "Direction: %d°" % int(rad_to_deg(ball.direction.angle()))
	arrow.rotation = ball.direction.angle()
