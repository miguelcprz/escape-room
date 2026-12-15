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
@onready var relief_anim: AnimationPlayer = $"../../UILayer/ReliefVignette/ReliefAnim"

enum voices {DOOR,SEEN_IT,OLD_PUNK,WHAT,RELIEF}

func _on_pain_anim_timer_timeout() -> void:
	if not MenuManager.is_in_game:
		return
		
	if is_playing_text:
		return
	
	if not player.has_neck_pain:
		return
	
	pain_anim.play("pain")
	var voice : Voice = pain_texts.get_children().pick_random()
	text_box.text = voice.text
	text_box.show()
	voice.finished.connect(text_box.hide,4)
	voice.play()

func play_voice(voice: voices) -> void:
	var this_voice : Voice
	match voice:
		voices.DOOR:
			this_voice = door_note_voice
		voices.SEEN_IT:
			this_voice = ive_seen_it_before_voice
		voices.OLD_PUNK:
			this_voice = velho_sacana_voice
		voices.WHAT:
			this_voice = what_voice
		voices.RELIEF:
			this_voice = pain_releaf_voice
			relief_anim.play("relief")
	
	text_box.show()
	text_box.text = this_voice.text
	this_voice.finished.connect(func():is_playing_text = false;text_box.hide(),4)
	this_voice.play()
	
	
