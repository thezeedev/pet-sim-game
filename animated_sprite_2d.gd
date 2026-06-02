extends AnimatedSprite2D
	
@onready var pet_spirtesheets = $AnimatedSprite2D

#func _ready():
	#play("Idle")

func _process(delta):
	$AnimatedSprite2D.play("Idle")
func _process(delta):
	if not $AnimatedSprite2D.is_playing():
		$AnimatedSprite2D.play("idle") #run where scene starts
	
func _on_pet_pressed() -> void:
	play("Sad")
	await get_tree().create_timer(3.0).timeout
	play("Happy")
	await get_tree().create_timer(1.0).timeout # Replace with function body.
	play("Idle")

func _on_feed_pressed() -> void:
	 # future: increase hunger bar
	play("Hungry")
	await get_tree().create_timer(3.0).timeout
	play("Happy")
	await get_tree().create_timer(1.0).timeout
	play("Idle")

func _on_drink_pressed():
	$AnimatedSprite2D.play("Thirsty")
	await get_tree().create_timer(3.0).timeout
	play("Happy") # Replace with function body.
	await get_tree().create_timer(1.0).timeout
	play("Idle")

func _on_bath_pressed() -> void:
	# future: increase clean bar
	play("Dirty")
	await get_tree().create_timer(3.0).timeout
	play("Happy") # Replace with function body.
	await get_tree().create_timer(1.0).timeout
	play("Idle")

func _on_sleep_pressed() -> void:
	 # Replace with function body.
	play ("Sleepy")
	await get_tree().create_timer(3.0).timeout
	play("Happy")
	await get_tree().create_timer(1.0).timeout
	play("Idle")
