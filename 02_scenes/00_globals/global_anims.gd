extends Node

func jump(sprite):
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(0.9,1.1), 0.1)
	tween.parallel().tween_property(sprite, "position", Vector2(0,-10), 0.1)
	tween.tween_property(sprite, "scale", Vector2(1.1,0.9), 0.1)
	tween.parallel().tween_property(sprite, "position", Vector2(0,0), 0.1)
	tween.tween_property(sprite, "scale", Vector2(1,1), 0.1)

func press(sprite):
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(1.05,0.95), 0.05)
	tween.tween_property(sprite, "scale", Vector2(0.95,1.05), 0.05)
	tween.tween_property(sprite, "scale", Vector2(1,1), 0.1)
