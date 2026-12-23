extends ColorRect

var is_afterimage: bool = false
var afterimage_timer: Timer
var move_speed := 8.0
var target_x := 82.0

func _ready() -> void:
	if is_afterimage:
		return
	
	afterimage_timer = Timer.new()
	add_child(afterimage_timer)
	afterimage_timer.one_shot = false
	afterimage_timer.timeout.connect(make_afterimage)
	afterimage_timer.autostart = true
	afterimage_timer.wait_time = 1.0 / 15.0
	afterimage_timer.start()

func _physics_process(delta: float) -> void:
	if is_afterimage:
		return
	
	position += Vector2.LEFT * move_speed * (delta * 30.0)
	
	if position.x <= 0.0:
		position.x = 314.0
	
	if Input.is_action_just_pressed("confirm"):
		var perfect_hit := position.x == target_x
		make_burstbolt(perfect_hit)
		print("Got %f points." % get_score())

func get_score() -> float:
	var topclose := (target_x - position.x) / move_speed
	var p := absf(topclose)
	if p == 0:
		return 150
	elif p == 1:
		return 120
	elif p == 2:
		return 110
	else:
		return 100 - (2.0 * p)

func make_afterimage() -> void:
	var dup: ColorRect = duplicate()
	dup.is_afterimage = true
	var afterimage := Afterimage.new(1.2, 0.4)
	afterimage.add_child(dup)
	get_parent().add_child(afterimage)

func make_burstbolt(gold: bool = false) -> void:
	var dup: ColorRect = duplicate()
	dup.is_afterimage = true
	if gold:
		dup.color = Color.YELLOW
	
	var afterimage := Afterimage.new(3.0, 1.0)
	if gold:
		afterimage.scale_rate = 6.0
	else:
		afterimage.scale_rate = 3.0
	afterimage.add_child(dup)
	get_parent().add_child(afterimage)
	
	afterimage.position += 0.5 * dup.size
	dup.position -= 0.5 * dup.size
