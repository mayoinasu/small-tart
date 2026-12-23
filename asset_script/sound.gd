extends Node2D

var bgm = preload("res://asset/audio/bgm.mp3")
var player: AudioStreamPlayer
var tween: Tween
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = AudioStreamPlayer.new()
	add_child(player)

func play_bgm(stream: AudioStream):
	if player.stream == stream and player.playing:
		return
	player.stream = stream
	player.volume_db = -15
	player.play()

func fade_in(from_db := -15, to_db := 0.0, duration := 2.0):
	if tween:
		tween.kill()
	player.volume_db = from_db
	tween = create_tween()
	tween.tween_property(player, "volume_db", to_db, duration)
#
func fade_out(duration := 1.5):
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(player, "volume_db", -40.0, duration)
	tween.tween_callback(player.stop)

 #Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
