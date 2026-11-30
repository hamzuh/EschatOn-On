extends Minigame

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("y"):
		print("weeeee")
		succeed = true
		end()
	else:
		succeed = false
		end()
