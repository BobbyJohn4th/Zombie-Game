extends Control



func resume():
	get_tree().paused = false
	self.visible = false
func pause(): 
	self.visible = true
	get_tree().paused = true
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Pause") and !get_tree().paused:
		pause()
	elif Input.is_action_just_pressed("Pause") and get_tree().paused:
		resume()

func _on_button_pressed():
	resume()


func _on_button_2_pressed():
	resume()
	get_tree().reload_current_scene()

func _on_button_3_pressed():
	get_tree().quit()


	
