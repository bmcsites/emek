extends Area2D
## The scoring area of the laundry basket. Every garment that goes in stays in the basket:
## it drops onto a pile that grows with each basket, until the laundry overflows the rim.
##
## The pile ("PileMouth") is drawn over the basket picture but clipped to the opening above
## the front rim, so garments sit inside the mouth: the first ones just peek over the rim,
## the pile rises with every basket and finally overflows over the top.
## Coordinates are pixels of basket.png (the basket node is scaled, the picture centred at (0, 3)).

signal basket_scored

const IMG_OFFSET := Vector2(-374.5, -475.0)   ## basket.png pixel -> basket local
const PER_LAYER := 5          ## garments per pile layer
const LAYER_STEP := 40.0      ## pile rise per layer (picture pixels)
const BOTTOM_Y := 255.0       ## first layer: just peeking over the front rim (lip at y 190)
const TOP_Y := 45.0           ## the pile stops rising here (overflowing the rim)
const ITEM_SCALE := 1.05

var _count := 0
var _mouth: Polygon2D


func _ready():
	body_entered.connect(_on_body_entered)
	_build_layers.call_deferred()   # the basket node is still adding its children here


func _on_body_entered(body):
	if body.is_in_group("cloth_ball"):
		var tex: Texture2D = null
		var spr = body.get_node_or_null("clothes")
		if spr:
			tex = spr.texture
		emit_signal("basket_scored")
		body.queue_free()
		if tex:
			_add_to_pile(tex)


func _build_layers() -> void:
	var basket := get_parent()
	var picture := basket.get_node("Sprite2D")

	# opening of the basket: everything above the lower arc of the inner rim
	# (inner rim ellipse in basket.png: centre (373, 138), radii 311 x 52)
	var pts := PackedVector2Array()
	pts.append(Vector2(20, -700))
	pts.append(Vector2(20, 70))
	pts.append(Vector2(62, 138))
	for i in range(1, 40):
		var x := 62.0 + i * (685.0 - 62.0) / 40.0
		var k := (x - 373.0) / 311.0
		pts.append(Vector2(x, 138.0 + 52.0 * sqrt(max(0.0, 1.0 - k * k))))
	pts.append(Vector2(685, 138))
	pts.append(Vector2(730, 70))
	pts.append(Vector2(730, -700))
	for i in pts.size():
		pts[i] += IMG_OFFSET
	_mouth = Polygon2D.new()
	_mouth.name = "PileMouth"
	_mouth.polygon = pts
	_mouth.clip_children = CanvasItem.CLIP_CHILDREN_ONLY
	basket.add_child(_mouth)
	basket.move_child(_mouth, picture.get_index() + 1)  # drawn over the picture


func _add_to_pile(tex: Texture2D) -> void:
	var layer := _count / PER_LAYER
	var slot := _count % PER_LAYER
	_count += 1

	var y: float = max(TOP_Y, BOTTOM_Y - layer * LAYER_STEP) - randf_range(0.0, 20.0)
	var x: float = lerp(130.0, 620.0, (slot + randf_range(0.2, 0.8)) / PER_LAYER)

	var s := Sprite2D.new()
	s.texture = tex
	s.scale = Vector2.ONE * ITEM_SCALE
	s.rotation = randf_range(-0.9, 0.9)
	s.flip_h = randf() < 0.5
	var target := Vector2(x, y) + IMG_OFFSET
	_mouth.add_child(s)

	# drop into place
	s.position = target - Vector2(0, 160)
	s.modulate.a = 0.0
	var tw := create_tween().set_parallel()
	tw.tween_property(s, "position", target, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.tween_property(s, "modulate:a", 1.0, 0.1)
