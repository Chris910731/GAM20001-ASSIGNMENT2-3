extends Control

# This runs once when the game starts
func _ready():
	# Using % allows Godot to find the button even if it's inside a Panel/Container
	%Button.grab_focus()

# MERGED FUNCTION: Handles both UI and Sound
func _on_button_pressed():
	# 1. Audio Logic (AU01)
	$ClickSound.play()
	print("Button clicked! Sound triggered by Mouse.")
	
	# 2. UI Logic (PR01)
	%Button.text = "Healed!"
	
	# 3. Progress Bar Logic (VA08)
	%ProgressBar.value += 10
	
	# Optional: Logic to reset if it hits the max
	if %ProgressBar.value >= 100:
		%Button.text = "Max Health!"

# This handles Keyboard/Gamepad events (AU01 requirement)
func _input(event):
	# "ui_accept" is usually Space or Enter by default
	if event.is_action_pressed("ui_accept"):
		if $ClickSound:
			$ClickSound.play()
		print("Sound triggered by Keyboard/Gamepad!")
