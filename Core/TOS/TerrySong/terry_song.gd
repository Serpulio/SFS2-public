extends AudioStreamPlayer3D
@export var frequency: float = 440.0
@export var is_playing_tone: bool = true
@export var amplitude: float = 0.25
var playback: AudioStreamGeneratorPlayback
var sample_hz: float
var phase: float = 0.0
func _ready() -> void:
	if stream is AudioStreamGenerator:
		sample_hz = stream.mix_rate
	play()
	playback = get_stream_playback()
func _process(_delta: float) -> void:
	if playback == null:
		return
	_fill_buffer()
func set_tone(freq: float, duration_sec: float = 0.0) -> void:
	frequency = max(freq, 1.0)
	is_playing_tone = true
	if duration_sec > 0.0:
		await get_tree().create_timer(duration_sec).timeout
		is_playing_tone = false
func stop_tone() -> void:
	is_playing_tone = false
func _fill_buffer() -> void:
	var frames_available: int = playback.get_frames_available()
	if frames_available <= 0:
		return
	var increment: float = frequency / sample_hz
	for _i in range(frames_available):
		var sample: float = 0.0
		if is_playing_tone and frequency > 0.0:
			sample = amplitude if phase < 0.5 else -amplitude
		playback.push_frame(Vector2(sample, sample))
		phase = fmod(phase + increment, 1.0)
