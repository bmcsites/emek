extends Area2D

signal basket_scored

func _ready():
	body_entered.connect(_on_body_entered)	

func _on_body_entered(body):
	if body.is_in_group("cloth_ball"):
		emit_signal("basket_scored")
		body.queue_free()
