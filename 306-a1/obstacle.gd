extends AnimatableBody2D
class_name Obstacle

@export var shrink_speed = 3.4
var rotation_speed = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CollisionPolygon2D.scale = Vector2.ONE*10.0
	$CollisionPolygon2D.rotate(randi_range(-360,360))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	$CollisionPolygon2D.scale -= Vector2.ONE * shrink_speed*delta
	rotation += rotation_speed * delta

	if $CollisionPolygon2D.scale.x < .0005:
		self.queue_free()
