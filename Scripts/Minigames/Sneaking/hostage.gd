extends Area2D

@onready var anims = $AnimatedSprite2D

func saved():
	anims.play("yippee")
