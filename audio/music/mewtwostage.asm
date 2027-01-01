Music_MewtwoStage:
	channel_count 4
	channel 1, Music_MewtwoStage_Ch1
	channel 2, Music_MewtwoStage_Ch2
	channel 3, Music_MewtwoStage_Ch3
	channel 4, Music_MewtwoStage_Ch4

Music_MewtwoStage_Ch1:
	tempo 112
	volume 7, 7
	duty_cycle 2
	note_type 12, 4, 8
	rest 16
	rest 16
	rest 16
	rest 16
.mainLoop:
	note_type 12, 4, 8
	pitch_sweep 8, 8
	volume_envelope 4, 8
	octave 4
	note C_, 1
	note D_, 1
	note C_, 1
	note D_, 1
	volume_envelope 5, 8
	note C_, 1
	note D_, 1
	volume_envelope 6, 8
	note C_, 1
	note D_, 1
	volume_envelope 7, 8
	note C_, 1
	note D_, 1
	volume_envelope 8, 8
	note C_, 1
	note D_, 1
	volume_envelope 9, 8
	note C_, 1
	note D_, 1
	volume_envelope 11, 8
	note C_, 1
	note D_, 1
	volume_envelope 12, 1
	sound_call .sub6
	sound_call .sub7
	sound_call .sub6
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	sound_call .sub1
	volume_envelope 12, 1
	sound_call .sub6
	sound_call .sub2
	sound_call .sub3
	sound_call .sub4
	sound_call .sub2
	sound_call .sub5
	sound_call .sub1
	volume_envelope 12, 1
	sound_call .sub6
	volume_envelope 12, 1
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 1
	volume_envelope 10, 1
	pitch_sweep 10, -5
	octave 4
	note F_, 1
	pitch_sweep 10, -5
	note F_, 1
	pitch_sweep 10, -5
	note C#, 1
	rest 1
	pitch_sweep 10, -5
	octave 3
	note G_, 1
	volume_envelope 12, 1
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	sound_call .sub6
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	volume_envelope 11, 1
	pitch_sweep 10, -5
	octave 4
	note C#, 1
	rest 1
	pitch_sweep 10, -5
	octave 3
	note G_, 1
	rest 1
	sound_call .sub1
	volume_envelope 12, 1
	sound_call .sub6
	sound_call .sub7
	sound_call .sub6
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	volume_envelope 11, 1
	pitch_sweep 10, -5
	octave 4
	note D#, 1
	pitch_sweep 10, -5
	note D#, 1
	pitch_sweep 10, -5
	note C#, 1
	pitch_sweep 10, -5
	note C#, 1
	pitch_sweep 10, -5
	octave 3
	note A#, 1
	pitch_sweep 10, -5
	note A#, 1
	volume_envelope 12, 1
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	sound_call .sub6
	sound_call .sub7
	sound_call .sub6
	sound_call .sub7
	sound_call .sub6
	sound_call .sub2
	sound_call .sub3
	sound_call .sub4
	sound_call .sub2
	sound_call .sub5
	sound_call .sub1
	sound_loop 0, .mainLoop

.sub1:
	note_type 8, 11, 1
	pitch_sweep 10, -5
	octave 4
	note D#, 1
	pitch_sweep 10, -5
	note D#, 1
	pitch_sweep 10, -5
	note D#, 1
	note_type 12, 11, 1
	pitch_sweep 10, -5
	octave 3
	note B_, 1
	pitch_sweep 10, -5
	note F#, 1
	sound_ret

.sub2:
	volume_envelope 12, 1
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	rest 1
	volume_envelope 11, 1
	pitch_sweep 10, -5
	octave 4
	note F_, 1
	rest 1
	pitch_sweep 10, -5
	octave 3
	note G_, 1
	rest 1
	pitch_sweep 10, -5
	note C_, 1
	rest 1
	sound_ret

.sub3:
	volume_envelope 12, 1
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	rest 1
	duty_cycle 0
	volume_envelope 10, 8
	pitch_sweep 8, 8
	octave 3
	note C#, 1
	rest 1
	duty_cycle 2
	volume_envelope 12, 1
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	rest 2
	pitch_sweep 10, -3
	note F_, 1
	sound_ret

.sub4:
	volume_envelope 12, 1
	pitch_sweep 10, -3
	note F_, 1
	rest 1
	pitch_sweep 10, -3
	note F_, 1
	rest 1
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	sound_ret

.sub5:
	volume_envelope 12, 1
	pitch_sweep 10, -3
	note F_, 1
	rest 1
	duty_cycle 0
	volume_envelope 10, 8
	pitch_sweep 8, 8
	octave 3
	note C#, 1
	rest 1
	duty_cycle 2
	volume_envelope 12, 1
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	rest 3
	duty_cycle 0
	volume_envelope 10, 8
	pitch_sweep 8, 8
	octave 3
	note C#, 1
	rest 1
	note E_, 1
	rest 1
	duty_cycle 2
	sound_ret

.sub6:
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 1
	pitch_sweep 10, -3
	note F_, 1
	rest 1
	sound_ret

.sub7:
	pitch_sweep 10, -3
	octave 2
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 3
	pitch_sweep 10, -3
	note F_, 1
	rest 2
	pitch_sweep 10, -3
	note F_, 1
	sound_ret

Music_MewtwoStage_Ch2:
	duty_cycle 2
	sound_call .sub6
	rest 4
	sound_call .sub6
	rest 4
	sound_call .sub8
	sound_call .sub6
	rest 4
	sound_call .sub6
	sound_call .sub7
	sound_call .sub7
	sound_call .sub7
	sound_call .sub7
	sound_call .sub8
	rest 4
	volume_envelope 12, 8
	octave 3
	note C_, 1
	volume_envelope 10, 8
	octave 2
	note A_, 1
	volume_envelope 7, 8
	note F_, 1
	volume_envelope 4, 8
	note D_, 1
	sound_call .sub6
.loop1:
	sound_call .sub6
	rest 12
	sound_loop 3, .loop1
	sound_call .sub6
	rest 4
	sound_call .sub6
	rest 4
.loop2:
	sound_call .sub6
	rest 12
	sound_loop 3, .loop2
	sound_call .sub6
	rest 8
	sound_call .sub6
.loop3:
	sound_call .sub6
	rest 12
	sound_loop 3, .loop3
	sound_call .sub6
	rest 4
	sound_call .sub6
	rest 4
.mainLoop:
	vibrato 18, 0, 4
	note_type 12, 1, -6
	octave 4
	note G_, 16
	vibrato 18, 4, 3
	sound_call .sub1
	sound_call .sub2
	sound_call .sub3
	sound_call .sub2
	sound_call .sub4
	sound_call .sub1
	duty_cycle 3
	volume_envelope 9, 8
	sound_call .sub5
	note_type 12, 9, 8
	note F#, 12
	note A_, 4
	note A#, 3
	note_type 6, 9, 8
	note D#, 1
	note D_, 1
	note_type 12, 9, 8
	note C#, 2
	note D_, 2
	volume_envelope 2, 8
	note D_, 2
	volume_envelope 1, 8
	note D_, 2
	rest 4
	note_type 6, 9, 8
	sound_call .sub5
	note F#, 14
	note F_, 1
	note F#, 1
	note G_, 14
	note F#, 1
	note G_, 1
	note G#, 12
	note A#, 1
	note B_, 1
	octave 5
	note C_, 1
	note C#, 1
	note D_, 2
	octave 4
	note A_, 2
	note F#, 2
	note D_, 2
	octave 3
	note A_, 2
	note F#, 2
	note D_, 2
	octave 2
	note A_, 2
	duty_cycle 2
	sound_call .sub2
	sound_call .sub3
	sound_call .sub2
	sound_call .sub4
	sound_loop 0, .mainLoop

.sub1:
	note_type 6, 11, 8
	octave 1
	note G_, 2
	volume_envelope 9, 8
	octave 4
	note F_, 1
	note F#, 1
	note G_, 2
	volume_envelope 1, 8
	note G_, 2
	volume_envelope 9, 8
	note A#, 2
	volume_envelope 1, 8
	note A#, 2
	volume_envelope 9, 8
	note E_, 4
	volume_envelope 11, 8
	octave 1
	note G_, 2
	rest 2
	volume_envelope 9, 8
	octave 3
	note A#, 2
	volume_envelope 1, 8
	note A#, 2
	volume_envelope 9, 8
	note A_, 2
	volume_envelope 1, 8
	note A_, 2
	volume_envelope 9, 8
	note A#, 4
	octave 4
	note G_, 2
	volume_envelope 1, 8
	note G_, 2
	volume_envelope 9, 8
	note A#, 2
	volume_envelope 1, 8
	note A#, 2
	volume_envelope 9, 8
	octave 5
	note F_, 2
	volume_envelope 1, 8
	note F_, 2
	volume_envelope 9, 8
	note E_, 2
	volume_envelope 1, 8
	note E_, 2
	volume_envelope 11, 8
	octave 1
	note G_, 2
	rest 2
	volume_envelope 9, 8
	octave 5
	note C#, 12
	octave 4
	note B_, 1
	note A#, 1
	note A_, 1
	note G#, 1
	note G_, 2
	rest 2
	note A#, 2
	volume_envelope 1, 8
	note A#, 2
	volume_envelope 9, 8
	note E_, 4
	volume_envelope 11, 8
	octave 1
	note G_, 2
	rest 2
	volume_envelope 9, 8
	octave 3
	note A#, 2
	volume_envelope 1, 8
	note A#, 2
	volume_envelope 9, 8
	note A_, 2
	volume_envelope 1, 8
	note A_, 2
	volume_envelope 9, 8
	note A#, 4
	octave 4
	note G_, 2
	volume_envelope 1, 8
	note G_, 2
	volume_envelope 9, 8
	note A#, 2
	volume_envelope 11, 8
	octave 1
	note G_, 2
	volume_envelope 9, 8
	octave 5
	note F_, 2
	volume_envelope 1, 8
	note F_, 2
	volume_envelope 9, 8
	note E_, 2
	volume_envelope 1, 8
	note E_, 2
	volume_envelope 11, 8
	octave 1
	note G_, 2
	rest 2
	volume_envelope 9, 8
	octave 5
	note G_, 8
	note F#, 1
	note F_, 1
	note E_, 1
	note D#, 1
	sound_ret

.sub2:
	volume_envelope 11, 8
	octave 1
	note G_, 2
	rest 6
	note G_, 2
	rest 6
	note G_, 2
	rest 6
	note G_, 2
	rest 2
	note G_, 2
	rest 2
	sound_ret

.sub3:
	note G_, 2
	rest 6
	note G_, 2
	rest 6
	note G_, 2
	rest 2
	duty_cycle 0
	octave 3
	note G_, 2
	rest 2
	duty_cycle 2
	octave 1
	note G_, 2
	rest 4
	note G_, 2
	sound_ret

.sub4:
	note G_, 2
	rest 2
	duty_cycle 0
	octave 3
	note G_, 2
	duty_cycle 2
	octave 1
	note G_, 2
	note G_, 2
	rest 6
	duty_cycle 0
	octave 3
	note G_, 2
	rest 2
	note A#, 2
	rest 2
	duty_cycle 2
	volume_envelope 6, 8
	octave 5
	note G_, 1
	rest 1
	octave 6
	note C#, 2
	octave 5
	note A#, 1
	rest 1
	octave 6
	note F_, 2
	sound_ret

.sub5:
	octave 3
	note A#, 2
	octave 4
	note D#, 2
	note G_, 2
	note A_, 2
	note A#, 15
	note B_, 1
	octave 5
	note C_, 7
	octave 4
	note B_, 1
	note A#, 8
	note A_, 3
	note G#, 1
	note G_, 12
	volume_envelope 2, 8
	note G_, 2
	rest 2
	volume_envelope 9, 8
	note D_, 1
	note D#, 1
	note E_, 1
	note F_, 1
	sound_ret

.sub6:
	note_type 3, 12, 8
	octave 2
	note F_, 1
	volume_envelope 11, 8
	note C#, 1
	volume_envelope 9, 8
	octave 1
	note A_, 1
	volume_envelope 5, 8
	note F#, 1
	sound_ret

.sub7:
	note_type 3, 12, 8
	octave 3
	note A#, 1
	volume_envelope 10, 8
	note F#, 1
	volume_envelope 8, 8
	note D#, 1
	volume_envelope 7, 8
	note C#, 1
	sound_ret

; unreferenced
	note_type 2, 12, 8
	octave 3
	note B_, 1
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 7, 8
	note D#, 1
	volume_envelope 4, 8
	octave 2
	note B_, 1
	sound_ret

.sub8:
	note_type 3, 12, 8
	octave 3
	note F#, 1
	volume_envelope 10, 8
	note D_, 1
	volume_envelope 7, 8
	octave 2
	note B_, 1
	volume_envelope 4, 8
	note A#, 1
	sound_ret

Music_MewtwoStage_Ch3:
	note_type 12, 2, 2
	rest 16
	octave 1
	note G_, 1
	octave 3
	note G_, 1
	note F#, 1
	note F_, 1
	octave 1
	note G_, 1
	octave 3
	note E_, 1
	note D#, 1
	note D_, 1
	octave 1
	note G_, 1
	octave 3
	note C#, 1
	note C_, 1
	octave 2
	note B_, 1
	octave 1
	note G_, 1
	octave 2
	note A#, 1
	octave 1
	note G_, 1
	octave 2
	note A_, 1
	octave 1
	note G_, 1
	note_type 6, 3, 2
	octave 5
	note G_, 1
	rest 1
	octave 6
	note G_, 1
	rest 1
	note D_, 1
	rest 1
	volume_envelope 2, 2
	octave 1
	note G_, 2
	rest 2
	volume_envelope 3, 2
	octave 6
	note G_, 1
	rest 3
	volume_envelope 2, 2
	octave 1
	note G_, 2
	volume_envelope 3, 2
	octave 6
	note D_, 1
	rest 1
	octave 1
	note G_, 2
	octave 6
	note G_, 1
	rest 1
	volume_envelope 2, 2
	octave 1
	note G_, 2
	volume_envelope 3, 2
	octave 5
	note G_, 1
	rest 1
	octave 6
	note G_, 1
	rest 1
	volume_envelope 2, 2
	octave 1
	note G_, 2
	note G_, 2
	octave 2
	note G_, 2
	note G#, 2
	note A_, 2
	octave 1
	note G_, 2
	octave 2
	note A#, 2
	note B_, 2
	octave 3
	note C_, 2
	octave 1
	note G_, 2
	octave 3
	note C#, 2
	note D_, 2
	note D#, 2
	octave 1
	note G_, 2
	octave 3
	note E_, 2
	octave 1
	note G_, 2
	octave 3
	note F_, 2
.mainLoop:
	note_type 12, 3, 2
	octave 3
	note G#, 8
	note_type 6, 2, 2
	note G#, 8
	volume_envelope 1, 2
	note G#, 8
	sound_call .sub1
	sound_call .sub2
	sound_call .sub1
	volume_envelope 2, 2
	sound_call .sub3
	octave 2
	note D_, 2
	rest 2
	note A_, 2
	octave 3
	note D_, 2
	octave 2
	note D_, 2
	rest 2
	note A_, 2
	octave 3
	note D_, 2
	octave 2
	note D_, 2
	rest 2
	note A_, 2
	octave 3
	note D_, 2
	octave 2
	note D_, 2
	rest 2
	note A_, 2
	octave 3
	note C#, 2
	note D_, 2
	octave 2
	note A_, 2
	octave 3
	note D_, 2
	note A_, 2
	octave 2
	note D_, 2
	rest 2
	note A_, 2
	octave 3
	note D_, 2
	note F#, 2
	note A_, 2
	note F#, 2
	note D_, 2
	octave 2
	note G#, 2
	note F#, 2
	note D_, 2
	octave 1
	note A_, 2
	sound_call .sub3
	octave 2
	note D_, 2
	note A_, 2
	note D_, 2
	note A_, 2
	octave 3
	note D_, 2
	note A_, 2
	note D_, 2
	octave 2
	note A_, 2
	note D_, 2
	note G#, 2
	note D_, 2
	note G#, 2
	octave 3
	note D_, 2
	note G#, 2
	note D_, 2
	octave 2
	note G#, 2
	note D_, 2
	note G_, 2
	note D_, 2
	note G_, 2
	octave 3
	note D_, 2
	note G_, 2
	note D_, 2
	octave 2
	note G_, 2
	note F#, 4
	note D_, 4
	note F#, 4
	octave 1
	note A_, 4
	sound_call .sub2
	sound_loop 0, .mainLoop

.sub1:
	note_type 6, 3, 2
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	volume_envelope 2, 2
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	octave 4
	note C#, 1
	octave 3
	note E_, 1
	volume_envelope 1, 2
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	volume_envelope 2, 2
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	volume_envelope 3, 2
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	octave 4
	note D_, 1
	octave 3
	note F_, 1
	sound_loop 2, .sub1
	sound_ret

.sub2:
	note_type 6, 3, 2
	octave 4
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	volume_envelope 2, 2
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	note A_, 1
	note C#, 1
	volume_envelope 1, 2
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	volume_envelope 2, 2
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	volume_envelope 3, 2
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	note A#, 1
	note D_, 1
	sound_loop 2, .sub2
	sound_ret

.sub3:
	octave 2
	note D#, 2
	rest 2
	note A#, 2
	octave 3
	note D#, 2
	octave 2
	note D#, 2
	rest 2
	note A#, 2
	octave 3
	note D#, 2
	octave 2
	note D#, 2
	rest 2
	note A#, 2
	octave 3
	note D#, 2
	octave 2
	note D#, 2
	rest 2
	note A#, 2
	octave 3
	note D_, 2
	note D#, 2
	octave 2
	note A#, 2
	octave 3
	note D#, 2
	note A#, 2
	octave 2
	note D#, 2
	rest 2
	note A#, 2
	octave 3
	note D#, 2
	octave 2
	note D#, 2
	rest 2
	note A#, 2
	octave 3
	note D#, 2
	octave 2
	note D#, 2
	rest 2
	note D_, 2
	note F#, 2
	sound_ret

Music_MewtwoStage_Ch4:
	toggle_noise 0
	drum_speed 12
	drum_note 9, 2
	drum_note 9, 2
	drum_note 9, 1
	drum_note 9, 2
	drum_note 9, 1
	drum_speed 8
	drum_note 3, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_speed 12
	drum_note 3, 1
	drum_note 3, 1
	drum_note 3, 2
	drum_note 3, 1
	drum_note 3, 1
	sound_call .sub1
	sound_call .sub2
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
.mainLoop:
	rest 16
	sound_call .sub3
	sound_call .sub2
	sound_call .sub1
	sound_call .sub4
	sound_call .sub3
	sound_call .sub5
	sound_call .sub6
	sound_call .sub3
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 9, 2
	drum_note 3, 1
	drum_note 3, 1
	sound_call .sub1
	sound_call .sub4
	sound_call .sub1
	sound_call .sub7
	sound_call .sub1
	sound_call .sub7
	sound_call .sub1
	sound_call .sub7
	sound_call .sub1
	sound_call .sub7
	sound_call .sub3
	sound_call .sub5
	sound_call .sub6
	sound_loop 0, .mainLoop

.sub1:
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 3, 1
	sound_ret

.sub2:
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 2
	drum_note 3, 1
	drum_note 3, 1
	sound_ret

.sub3:
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 3, 1
	sound_ret

.sub4:
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_speed 8
	drum_note 3, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_speed 12
	drum_note 3, 1
	drum_note 3, 1
	sound_ret

.sub5:
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 2
	drum_note 3, 1
	drum_note 3, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 3, 1
	sound_ret

.sub6:
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_speed 8
	drum_note 3, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_speed 12
	drum_note 3, 1
	drum_note 3, 1
	sound_ret

.sub7:
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 9, 1
	drum_note 2, 1
	drum_note 9, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 8, 1
	drum_note 3, 1
	drum_note 9, 1
	drum_note 3, 1
	drum_note 9, 1
	sound_ret
