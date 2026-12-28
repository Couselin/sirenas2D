extends Node

func jump(sprite):
	var scale = sprite.scale.x
	var scaleL = scale + scale * 0.1
	var scaleS = scale - scale * 0.1
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(scaleS,scaleL), 0.1)
	tween.parallel().tween_property(sprite, "position", Vector2(0,-10), 0.1)
	tween.tween_property(sprite, "scale", Vector2(scaleL,scaleS), 0.1)
	tween.parallel().tween_property(sprite, "position", Vector2(0,0), 0.1)
	tween.tween_property(sprite, "scale", Vector2(scale,scale), 0.1)

func press(sprite):
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(1.05,0.95), 0.05)
	tween.tween_property(sprite, "scale", Vector2(0.95,1.05), 0.05)
	tween.tween_property(sprite, "scale", Vector2(1,1), 0.1)

func damage(sprite):
	var tween = create_tween()
	tween.tween_property(sprite, "modulate", Color(1,0,0), 0.05)
	tween.tween_property(sprite, "modulate", Color(1,1,1), 0.05)
