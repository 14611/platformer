extends CharacterBody2D


const SPEED = 120.0
const JUMP_VELOCITY = -300.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var explosion = $Explosion
@onready var jump_sound: AudioStreamPlayer = $JumpSound
@onready var explosion_sound: AudioStreamPlayer = $ExplosionSound

var is_dead := false

func _ready() -> void:
	explosion.emitting = false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	update_animation(direction)
	move_and_slide()

func update_animation(direction: float) -> void:
	if direction != 0:
		sprite.flip_h = direction < 0
	if not is_on_floor():
		sprite.play("jump")
	elif direction != 0:
		sprite.play("move")
	else:
		sprite.play("default")

func die() -> void:
	if is_dead:
		return
	is_dead = true
	set_physics_process(false)
	sprite.hide()
	$CollisionShape2D.set_deferred("disabled", true)
	explosion.restart()
	explosion.emitting = true
	explosion_sound.play()
	await get_tree().create_timer(explosion.lifetime).timeout
	get_tree().reload_current_scene()
