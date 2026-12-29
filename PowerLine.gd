extends Node2D

const POWER_LINE = preload("uid://bo3xgrm6lrsa8")

var selected: Line2D = null
@export var linewidth: float = 10.0
var points: Array[Vector2] = []
var lines: Array[Line2D]= []

func _input(_event: InputEvent) -> void:
	var pos : Vector2 = get_viewport().get_mouse_position()
	if(Input.is_action_just_pressed("create line")):
		if selected == null:
			points.append(pos)
			if points.size() >= 2:
				_create_line()
		else:
			edit_line(selected,pos)
			selected = null

	if Input.is_action_just_pressed("edit line"):
		selected = _check_selected(pos)
		

func _check_selected(pos : Vector2) -> Line2D:
	for line in lines:
		if line.global_position.distance_to(pos) <= 100:
			return line
	return null

func _create_line() -> void:

	var line = POWER_LINE.instantiate()
	add_child(line)
	line.global_position = points[0]
	var l = line.get_child(0)
	l.points.clear()
	l.add_point(Vector2.ZERO)
	l.add_point(points[1] - points[0])
	l.default_color = Color.GRAY
	l.width = linewidth
	lines.append(l)
	points.clear()

func edit_line(line: Line2D,pos: Vector2) -> void:
	line.add_point(pos+line.position,0)
	print_debug("additional point added")
