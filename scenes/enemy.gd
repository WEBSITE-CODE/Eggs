extends RigidBody2D

signal death
@export var end: Vector2
@export var start: Vector2
@export var speed = 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	position = position.move_toward(end, delta * speed)
	position = position.move_toward(start, delta * speed)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.name == "Player"):
		death.emit()
		
