extends Area2D

## Smoothly zooms the player's Camera2D out for the sunset moving-platform vista
## and restores the normal zoom once the player exits the zone.

@export var sunset_zoom := Vector2(1.35, 1.35)
@export var zoom_duration: float = 0.85
@export var camera_path: NodePath = ^"../CharacterBody2D/Camera2D"

var _normal_zoom := Vector2(2.3, 2.3)
var _camera: Camera2D
var _zoom_tween: Tween


func _ready() -> void:
	_camera = get_node_or_null(camera_path) as Camera2D
	if _camera:
		_normal_zoom = _camera.zoom
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _on_body_entered(body: Node2D) -> void:
	if not is_inside_tree():
		return
	var cam := _resolve_camera(body)
	if cam == null:
		return
	_tween_zoom(cam, sunset_zoom)


func _on_body_exited(body: Node2D) -> void:
	if not is_inside_tree():
		return
	var cam := _resolve_camera(body)
	if cam == null:
		return
	_tween_zoom(cam, _normal_zoom)


func _resolve_camera(body: Node2D) -> Camera2D:
	if not (body is CharacterBody2D):
		return null
	if _camera and is_instance_valid(_camera):
		return _camera
	return body.get_node_or_null("Camera2D") as Camera2D


func _tween_zoom(cam: Camera2D, target_zoom: Vector2) -> void:
	if not is_instance_valid(cam) or not cam.is_inside_tree():
		return
	if _zoom_tween and _zoom_tween.is_valid():
		_zoom_tween.kill()
	_zoom_tween = create_tween()
	_zoom_tween.set_trans(Tween.TRANS_SINE)
	_zoom_tween.set_ease(Tween.EASE_IN_OUT)
	_zoom_tween.tween_property(cam, "zoom", target_zoom, zoom_duration)
