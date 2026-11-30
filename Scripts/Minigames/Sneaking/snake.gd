extends CharacterBody2D

@onready var anims: AnimatedSprite2D = $AnimatedSprite2D
@onready var sfx: AudioStreamPlayer = $AudioStreamPlayer

var moveable: bool = true
var moving: bool = false
var speed: float = 10
var audiopos = 0

func _ready() -> void:
	anims.play("box")
	sfx.stream = load("res://Audio/Minigames/Sneaking/encounter.mp3")

func _input(event: InputEvent) -> void:
	if moveable:
		if event.is_action_pressed("OneButton"):
			moving = true
			sfx.play(audiopos)
		if event.is_action_released("OneButton"):
			moving = false
			audiopos = sfx.get_playback_position()
			sfx.stop()
	
func _physics_process(delta: float) -> void:
	if moveable:
		if moving:
			anims.play("walk")
			velocity = Vector2(0, -1) * speed
		else:
			anims.play("box")
			velocity = Vector2(0, 0)
		move_and_slide()
	else:
		anims.play("default")
		sfx.stop()
