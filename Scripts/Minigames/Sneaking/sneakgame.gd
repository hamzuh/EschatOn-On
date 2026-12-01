extends Minigame

@onready var snake = $snake
@onready var guard = $guard
@onready var hostage = $hostage
@onready var sfx = $alert
@onready var gameover = $gameover

func _on_static_body_2d_body_entered(body: Node2D) -> void:
	if body == $snake:
		hostage.saved()
		succeed = true
		end()

func _physics_process(delta: float) -> void:
	if guard.seeing && snake.moving && snake.moveable:
		snake.moveable = false
		guard.saw = true
		sfx.play()
		await get_tree().create_timer(1.0).timeout
		succeed = false
		end()
