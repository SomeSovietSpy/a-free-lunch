extends CharacterBody2D

const SPEED = 300.0
const JUMP = -400.0
@export var street_length = 1152
var sprite

func _ready():
	for child in get_children():
		if child is AnimatedSprite2D:
			sprite = child
	
	if street_length == 4000:
		position.x = Whyjoboverfun.street_x
		$lightscameraaction.reset_smoothing()
func _physics_process(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Whyjoboverfun.freespeech:
		velocity.x = 0
		sprite.play("idleofman")
		move_and_slide()
		return
	
	var jump = Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP) or Input.is_key_pressed(KEY_SPACE)
	if jump and is_on_floor():
		velocity.y = JUMP
		timetoparty.play("jump")

	var direction = 0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direction -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direction += 1

	if direction !=0:
		sprite.flip_h = direction < 0
		sprite.play("heyimwalkinghere")
	else:
		sprite.play("idleofman")
	velocity.x = direction * SPEED
	move_and_slide()
	position.x = clamp(position.x, 20, street_length - 20)
