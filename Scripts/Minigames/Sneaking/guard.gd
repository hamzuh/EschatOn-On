extends Node2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $turntimer
@onready var sfx: AudioStreamPlayer = $AudioStreamPlayer
@onready var exclamationsprite: Sprite2D = $exclamation

var seeing: bool = false
var saw: bool = false

func _ready() -> void:
	exclamationsprite.visible = false
	sprite.play("back")
	timer.start(randf_range(0.75, 3.25))

func _physics_process(delta: float) -> void:
	if saw:
		exclamationsprite.visible = true
	
func _on_turntimer_timeout() -> void:
	if not saw:
		if not seeing:
			sprite.speed_scale = randf_range(1, 1.5)
			sprite.play("turn")
		else:
			seeing = false
			sprite.speed_scale = 1
			sprite.play("turn_back")
		
func _on_animated_sprite_2d_animation_finished() -> void:
	if not saw:
		if sprite.animation == "turn":
			sfx.stream = load("res://Audio/Minigames/Sneaking/guardthink.wav")
			sfx.play()
			seeing = true
			timer.start(randf_range(0.75, 3.25))
		else:
			timer.start(randf_range(1.5, 3))
