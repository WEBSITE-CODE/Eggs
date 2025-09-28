extends CharacterBody2D

@export var SPEED:float = 300
@export var JUMP_VELOCITY:float = -500.0
@export var pos: Vector2

var dead = false

func _ready() -> void:
	$CollisionShape2D.disabled = true
	dead = true
	hide()
	
func start():
	#position = pos
	$AnimatedSprite2D.play("idle")
	$CollisionShape2D.disabled = false
	dead = false
	$Music.play()
	show()

func _physics_process(delta: float) -> void:
	if dead:
		$AnimatedSprite2D.play("cracked")
		return
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
		#choose the correct animation
		if velocity.x > 0:
			#left
			$AnimatedSprite2D.play("roll")
			#$AnimatedSprite2D.flip_v = true
		elif velocity.x < 0:
			#right
			$AnimatedSprite2D.play_backwards("roll")
			#$AnimatedSprite2D.flip_v = false
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		$AnimatedSprite2D.play("idle")

	move_and_slide()


func _on_enemy_death() -> void:
	if not dead:
		dead = true
		$Music.stop()
		$Dead.play()
		$RestartTimer.start()

func _on_pan_fried() -> void:
	dead = true
	$Music.stop()
	$Win.play()


func _on_restart_timer_timeout() -> void:
	dead = false
	position = pos
	$Music.play()
