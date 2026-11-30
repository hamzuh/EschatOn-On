extends Minigame

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("x"):
		print("weeeee")
		succeed = true
		end()
	else:
		succeed = false
		end()
