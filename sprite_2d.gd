extends CharacterBody2D
var angv = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
				 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = -500
		rotation = 6 
	if rotation > 0:
		angv = 0
		print("hi")
	if rotation < 0:
		angv += .0001 
		print("ho")

	velocity.y += 1000 * delta
	rotation = rotation + angv 
	print(rotation)
	move_and_slide()
