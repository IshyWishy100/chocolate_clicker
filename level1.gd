extends Control

var level := 1

var score := 0
var click := 1
var auto := 0

var click_cost := 10
var auto_cost := 50
var timer_cost := 75

var popup_shown : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.add_theme_font_size_override("font_size", 45)
	$click_particles.amount_ratio = 0
	if level == 1:
		$prestige_confirm.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Label.text = str(score)
	$HBoxContainer/upgrade_click.text = "👆" + str(click_cost)
	$HBoxContainer/upgrade_auto.text = "🤖" + str(auto_cost)
	$HBoxContainer/upgrade_timer.text = "⏱️" + str(timer_cost)
	if auto_cost > 50:
		$timer_label.text = str(snapped($HBoxContainer/upgrade_auto/Timer.time_left, 0.1))+'s'
	if score >= 1000000000 and level == 1:
		if not popup_shown:
			$AcceptDialog.popup_centered_clamped()
			$prestige_confirm.show()
			popup_shown = true
	if timer_cost >= 105000000:
		$timer_upgrade_status.text = "MAX"
		$HBoxContainer/upgrade_timer.disabled = true

func _on_texture_button_pressed() -> void:
	score += click
	$click_particles.amount_ratio = 1
	await get_tree().create_timer(0.2).timeout
	$click_particles.amount_ratio = 0

func _on_upgrade_click_pressed() -> void:
	if score >= click_cost:
		click *= 2
		score -= click_cost
		click_cost = int(click_cost*2.25)
		$click_particles.amount *= 1.5

func _on_upgrade_auto_pressed() -> void:
	if score >= auto_cost:
		if auto == 0:
			auto += 1
			$HBoxContainer/upgrade_auto/Timer.start()
		else:
			auto *= 3
		score -= auto_cost
		auto_cost = int(auto_cost*2.5)

func _on_timer_timeout() -> void:
	score += auto
	$HBoxContainer/upgrade_auto/Timer.start()
	

func _on_upgrade_timer_pressed() -> void:
	if score >= timer_cost and $timer_upgrade_status.text != "MAX":
		$HBoxContainer/upgrade_auto/Timer.wait_time -= 0.1
		score -= timer_cost
		timer_cost = int(timer_cost * 2.75)


func _on_accept_dialog_confirmed() -> void:
	get_tree().change_scene_to_file("res://scenes/level2.tscn")
	level += 1


func _on_prestige_confirm_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level2.tscn")
	level += 1

func _on_check_button_toggled(toggled_on: bool) -> void:
	$snow_particles.emitting = toggled_on
	$snow_particles2.emitting = toggled_on
