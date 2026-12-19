class_name TextManager extends Node
@export var player : Player
@export var pain_anim_timer : Timer
@export var pain_anim : AnimationPlayer
var is_playing_text : bool = false
@export var text_box : Label
@onready var pain_texts: Node = $PainTexts
@onready var door_note_voice: Voice = $DoorNoteVoice
@onready var ive_seen_it_before_voice: Voice = $IveSeenItBeforeVoice
@onready var velho_sacana_voice: Voice = $VelhoSacanaVoice
@onready var what_voice: Voice = $WhatVoice
@onready var pain_releaf_voice: Voice = $PainReleafVoice
@onready var locked_handle_voice: Voice = $LockedHandleVoice
@onready var relief_anim: AnimationPlayer = $"../../UILayer/ReliefVignette/ReliefAnim"

enum voices {DOOR,SEEN_IT,OLD_PUNK,WHAT,RELIEF,BED}

var current_pain_voice : Voice
var current_event_voice : Voice

func _on_pain_anim_timer_timeout() -> void:
	if not MenuManager.is_in_game:
		return
		
	if is_playing_text:
		return
	
	if not player.has_neck_pain:
		return
	
	pain_anim.play("pain")
	var pain_texts_no_repeat : Array = pain_texts.get_children()
	if current_pain_voice:
		pain_texts_no_repeat.erase(current_pain_voice)
		
	current_pain_voice = pain_texts_no_repeat.pick_random()
	text_box.text = current_pain_voice.text
	text_box.show()
	current_pain_voice.finished.connect(text_box.hide,4)
	current_pain_voice.play()

func play_voice(voice: voices) -> void:
	if current_pain_voice:
		current_pain_voice.stop()
	
	if current_event_voice:
		if current_event_voice.playing:
			await current_event_voice.finished
	
	is_playing_text = true

	match voice:
		voices.DOOR:
			current_event_voice = door_note_voice
		voices.SEEN_IT:
			current_event_voice = ive_seen_it_before_voice
		voices.OLD_PUNK:
			current_event_voice = velho_sacana_voice
		voices.WHAT:
			current_event_voice = what_voice
		voices.RELIEF:
			current_event_voice = pain_releaf_voice
			relief_anim.play("relief")
		voices.BED:
			current_event_voice = locked_handle_voice
	
	text_box.show()
	text_box.text = current_event_voice.text
	current_event_voice.finished.connect(
		func():
			is_playing_text = false
			text_box.hide()
			current_event_voice = null
			,4)

	current_event_voice.play()
	
	
