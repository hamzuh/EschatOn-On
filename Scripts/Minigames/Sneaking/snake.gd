extends CharacterBody2D

@onready var anims: AnimatedSprite2D = $AnimatedSprite2D

var moving: bool = false
var speed: float = 10

func _ready() -> void:
	anims.play("box")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("OneButton"):
		moving = true
	if event.is_action_released("OneButton"):
		moving = false
	
func _physics_process(delta: float) -> void:
	if moving:
		anims.play("walk")
		velocity = Vector2(0, -1) * speed
	else:
		anims.play("box")
		velocity = Vector2(0, 0)
	move_and_slide()
