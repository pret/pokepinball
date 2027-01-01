Music_EndCredits:
	channel_count 4
	channel 1, Music_EndCredits_Ch1
	channel 2, Music_EndCredits_Ch2
	channel 3, Music_EndCredits_Ch3
	channel 4, Music_EndCredits_Ch4

Music_EndCredits_Ch1:
	tempo 144
	volume 7, 7
	pitch_offset 1
	vibrato 20, 2, 4
	duty_cycle 2
	note_type 8, 9, 3
	rest 3
	octave 3
	note F#, 3
	octave 4
	note F#, 3
	note E_, 3
	note D_, 3
	note C_, 2
	octave 3
	note B_, 2
	note A_, 2
	note B_, 2
	note A_, 2
	note G_, 2
.loop1:
	note_type 6, 4, 8
	octave 3
	note A_, 1
	volume_envelope 1, 8
	note A_, 1
	volume_envelope 4, 8
	octave 4
	note D_, 1
	volume_envelope 1, 8
	note D_, 1
	sound_loop 2, .loop1
.loop2:
	volume_envelope 6, 8
	octave 3
	note A_, 1
	volume_envelope 2, 8
	note A_, 1
	volume_envelope 6, 8
	octave 4
	note D_, 1
	volume_envelope 2, 8
	note D_, 1
	sound_loop 2, .loop2
.loop3:
	volume_envelope 8, 8
	octave 3
	note A_, 1
	volume_envelope 2, 8
	note A_, 1
	volume_envelope 8, 8
	octave 4
	note F#, 1
	volume_envelope 2, 8
	note F#, 1
	sound_loop 2, .loop3
	volume_envelope 10, 8
	octave 3
	note A_, 1
	volume_envelope 2, 8
	note A_, 1
	volume_envelope 10, 8
	octave 4
	note F#, 1
	volume_envelope 2, 8
	note F#, 1
	volume_envelope 8, 8
	note D_, 4
	duty_cycle 3
	volume_envelope 9, 8
	sound_call .sub
.mainLoop:
	transpose 0, 1
	sound_call .sub
	transpose 0, 5
	sound_call .sub
	transpose 0, 0
	note D_, 2
	rest 2
	note D_, 4
	rest 4
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	octave 3
	note B_, 1
	rest 1
	note G_, 2
	note D_, 2
	octave 5
	note D_, 6
	rest 2
	octave 3
	note D_, 2
	rest 2
	note D_, 4
	rest 4
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D#, 2
	rest 2
	note D#, 4
	rest 4
	note D#, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 2
	rest 2
	note E_, 4
	rest 4
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	note F_, 2
	rest 2
	note F_, 4
	rest 4
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	note C_, 2
	octave 3
	note E_, 4
	note F#, 2
	rest 2
	note E_, 2
	rest 2
	note E_, 1
	rest 15
	note_type 12, 11, 3
	rest 16
	note_type 6, 8, 8
	octave 4
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 4
	rest 4
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note D#, 2
	rest 2
	note D#, 2
	rest 2
	note G_, 8
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	note E_, 4
	rest 4
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	note F_, 2
	rest 2
	note F_, 4
	octave 3
	note B_, 4
	note F_, 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	note_type 8, 8, 8
	note C_, 1
	note E_, 1
	note G_, 1
	note_type 12, 8, 8
	octave 4
	note C_, 1
	volume_envelope 2, 8
	note C_, 1
	note_type 8, 8, 8
	octave 3
	note E_, 1
	note G_, 1
	octave 4
	note C_, 1
	note_type 12, 8, 8
	note C#, 1
	volume_envelope 2, 8
	note C#, 1
	note_type 8, 6, 8
	octave 3
	note G_, 1
	octave 4
	note C#, 1
	note F#, 1
	note_type 12, 6, 8
	note G_, 1
	note E_, 1
	note C#, 1
	octave 3
	note A_, 1
	volume_envelope 8, 8
	octave 4
	note D_, 1
	octave 3
	note A_, 1
	note F#, 1
	note D_, 1
	note A_, 1
	note F#, 1
	note D_, 1
	octave 2
	note A_, 1
	octave 4
	note F#, 1
	note E_, 1
	note D_, 1
	octave 3
	note A_, 1
	note_type 6, 8, 8
	octave 4
	note G#, 1
	note A_, 7
	duty_cycle 2
	vibrato 20, 0, 4
	rest 8
	note_type 8, 8, 8
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	note A#, 6
	rest 6
	rest 6
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A_, 6
	rest 6
	rest 6
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	volume_envelope 5, 8
	note A#, 6
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note B_, 6
	note B_, 1
	rest 1
	volume_envelope 6, 8
	note B_, 1
	rest 1
	volume_envelope 7, 8
	note B_, 1
	rest 1
	note_type 12, 8, 8
	octave 5
	note F#, 1
	rest 1
	note F#, 1
	rest 1
	note_type 8, 9, 8
	note F#, 1
	rest 1
	note F#, 1
	rest 1
	note F#, 1
	rest 1
	vibrato 20, 2, 4
	note_type 12, 6, 2
	octave 3
	note B_, 2
	octave 4
	note C_, 1
	octave 3
	note G_, 1
	octave 4
	note C_, 2
	note E_, 2
	note_type 8, 6, 2
	note G_, 2
	note F#, 2
	note F_, 2
	note E_, 2
	note D#, 2
	note C#, 2
	note D_, 2
	note C#, 2
	note C_, 2
	octave 3
	note B_, 2
	note A#, 2
	note A_, 2
	note_type 12, 6, 2
	note G_, 1
	note D_, 1
	note G_, 1
	note B_, 1
	octave 4
	note F_, 1
	note E_, 1
	note D_, 1
	note C_, 1
	note C_, 1
	octave 3
	note A_, 1
	note E_, 1
	note A_, 1
	octave 5
	note A_, 1
	volume_envelope 1, 8
	note A_, 1
	volume_envelope 6, 2
	note E_, 1
	note C_, 1
	octave 4
	note C_, 1
	octave 3
	note A_, 1
	note F_, 1
	octave 4
	note C_, 1
	octave 5
	note A_, 1
	volume_envelope 1, 8
	note A_, 1
	volume_envelope 6, 2
	note F_, 1
	note C_, 1
	volume_envelope 9, 8
	octave 3
	note A_, 3
	note G#, 1
	note G_, 1
	rest 1
	note A_, 2
	rest 2
	note B_, 2
	note_type 8, 9, 8
	octave 4
	note F#, 1
	rest 1
	note F#, 1
	rest 1
	note F#, 1
	rest 1
	volume_envelope 8, 5
	octave 5
	note E_, 6
	note D#, 6
	note D_, 6
	note C#, 6
	note D_, 6
	note C_, 6
	octave 4
	note B_, 6
	octave 5
	note D_, 6
	duty_cycle 3
	note_type 6, 10, 8
	octave 4
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	note E_, 4
	rest 4
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	note E_, 2
	rest 2
	note E_, 2
	rest 2
	note_type 8, 10, 8
	note E_, 1
	rest 1
	note C#, 1
	rest 1
	note E_, 1
	rest 1
	note_type 12, 5, 2
	note F#, 1
	note A_, 1
	volume_envelope 7, 2
	note F#, 1
	note A_, 1
	volume_envelope 9, 2
	note F#, 1
	note A_, 1
	volume_envelope 11, 2
	note F#, 1
	note A_, 1
	volume_envelope 5, 2
	note F#, 1
	octave 5
	note D_, 1
	volume_envelope 7, 2
	octave 4
	note A_, 1
	octave 5
	note D_, 1
	volume_envelope 9, 2
	octave 4
	note A_, 1
	octave 5
	note D_, 1
	volume_envelope 11, 2
	octave 4
	note A_, 1
	octave 5
	note D_, 1
	volume_envelope 9, 8
	octave 3
	note B_, 1
	rest 1
	note B_, 2
	rest 2
	note_type 6, 9, 8
	note B_, 1
	rest 1
	note B_, 1
	rest 1
	note B_, 2
	rest 2
	note B_, 2
	rest 10
	sound_loop 0, .mainLoop

.sub:
	octave 3
	note B_, 2
	rest 2
	note B_, 4
	rest 4
	note B_, 1
	rest 1
	note B_, 1
	rest 1
	note B_, 2
	rest 2
	note B_, 2
	rest 10
	sound_ret

Music_EndCredits_Ch2:
	vibrato 20, 2, 4
	duty_cycle 2
	note_type 12, 11, 3
	rest 2
	octave 4
	note D_, 2
	octave 5
	note D_, 2
	note C_, 2
	octave 4
	note B_, 2
	note_type 8, 11, 3
	note A_, 2
	note G_, 2
	note F#, 2
	note G_, 2
	note F#, 2
	note F_, 2
	volume_envelope 5, 7
	note F#, 6
	volume_envelope 6, 7
	note G_, 6
	volume_envelope 8, 7
	note A_, 6
	volume_envelope 10, 7
	octave 5
	note C_, 6
	duty_cycle 3
	note_type 6, 10, 8
	octave 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	sound_call .sub1
.mainLoop:
	transpose 0, 2
	sound_call .sub2
	note A_, 2
	volume_envelope 2, 8
	note A_, 2
	volume_envelope 10, 8
	octave 5
	note G_, 2
	volume_envelope 8, 8
	octave 2
	note A_, 1
	note G#, 1
	volume_envelope 10, 8
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	transpose 0, 5
	sound_call .sub2
	octave 5
	note C_, 2
	volume_envelope 2, 8
	note C_, 2
	volume_envelope 10, 8
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	octave 4
	note E_, 4
	volume_envelope 7, 8
	note D#, 1
	note D_, 1
	note C#, 1
	note C_, 1
	transpose 0, 4
	sound_call .sub2
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note D_, 1
	volume_envelope 2, 8
	note D_, 1
	volume_envelope 10, 8
	octave 3
	note B_, 2
	octave 4
	note D_, 2
	octave 5
	note G_, 6
	octave 3
	note A_, 1
	note A#, 1
	note B_, 4
	note A#, 4
	note A_, 4
	note B_, 4
	volume_envelope 2, 8
	note B_, 2
	rest 2
	duty_cycle 2
	volume_envelope 10, 2
	octave 4
	note B_, 1
	volume_envelope 2, 2
	note B_, 1
	volume_envelope 10, 2
	note B_, 2
	note A#, 1
	volume_envelope 2, 2
	note A#, 1
	volume_envelope 10, 2
	note A#, 2
	note A_, 1
	volume_envelope 2, 2
	note A_, 1
	volume_envelope 10, 2
	note A_, 2
	duty_cycle 3
	volume_envelope 10, 8
	octave 3
	note B_, 4
	note A#, 4
	note A_, 4
	note B_, 4
	volume_envelope 2, 8
	note B_, 2
	rest 2
	duty_cycle 2
	volume_envelope 10, 2
	octave 4
	note B_, 1
	volume_envelope 2, 2
	note B_, 1
	volume_envelope 10, 2
	note B_, 2
	octave 5
	note C_, 1
	volume_envelope 2, 2
	note C_, 1
	volume_envelope 10, 2
	note C_, 2
	note D_, 1
	volume_envelope 2, 2
	note D_, 1
	volume_envelope 10, 2
	note D_, 2
	duty_cycle 3
	volume_envelope 10, 8
	octave 4
	note E_, 1
	volume_envelope 2, 8
	note E_, 1
	volume_envelope 10, 8
	note E_, 2
	octave 3
	note G_, 4
	note A_, 2
	volume_envelope 2, 8
	note A_, 2
	volume_envelope 10, 8
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 2
	rest 1
	volume_envelope 10, 8
	note B_, 4
	note_type 8, 10, 8
	note A_, 2
	note G#, 2
	note G_, 2
	note_type 6, 10, 8
	note F_, 1
	note F#, 3
	note E_, 2
	volume_envelope 2, 8
	note E_, 2
	volume_envelope 10, 8
	note D_, 2
	volume_envelope 2, 8
	note D_, 2
	rest 4
	volume_envelope 10, 8
	octave 4
	note D_, 2
	note F#, 2
	note A_, 2
	octave 5
	note C_, 2
	octave 4
	note A#, 8
	duty_cycle 2
	sound_call .sub4
	note B_, 2
	volume_envelope 2, 8
	note B_, 2
	volume_envelope 10, 8
	octave 5
	note C_, 4
	note D_, 4
	sound_call .sub4
	note G_, 4
	note A_, 4
	note G_, 4
	octave 5
	note E_, 4
	octave 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note A_, 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	rest 3
	volume_envelope 10, 8
	note A#, 1
	note B_, 4
	note A_, 4
	note G_, 4
	note G#, 1
	note A_, 11
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	octave 5
	note D_, 2
	octave 4
	note A_, 2
	note F#, 2
	note D_, 2
	octave 5
	note F_, 1
	note F#, 7
	vibrato 20, 0, 4
	sound_call .sub3
	volume_envelope 10, 8
	note G_, 6
	octave 2
	note C#, 1
	volume_envelope 2, 8
	note C#, 1
	volume_envelope 10, 8
	note A#, 1
	volume_envelope 2, 8
	note A#, 1
	volume_envelope 10, 8
	octave 3
	note C#, 1
	volume_envelope 2, 8
	note C#, 1
	volume_envelope 10, 8
	octave 2
	note D_, 6
.loop1:
	octave 5
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	sound_loop 3, .loop1
	note F#, 6
	octave 2
	note D_, 1
	volume_envelope 2, 8
	note D_, 1
	volume_envelope 10, 8
	note A_, 1
	volume_envelope 2, 8
	note A_, 1
	volume_envelope 10, 8
	note C#, 1
	volume_envelope 2, 8
	note C#, 1
	volume_envelope 10, 8
	sound_call .sub3
	volume_envelope 6, 8
	note G_, 6
.loop2:
	volume_envelope 6, 8
	note G_, 1
	volume_envelope 1, 8
	note G_, 1
	sound_loop 3, .loop2
	volume_envelope 8, 8
	note G#, 6
.loop3:
	volume_envelope 7, 8
	note G#, 1
	volume_envelope 1, 8
	note G#, 1
	sound_loop 3, .loop3
.loop4:
	note_type 12, 10, 8
	note A_, 1
	volume_envelope 2, 8
	note A_, 1
	sound_loop 2, .loop4
.loop5:
	note_type 8, 11, 8
	note A_, 1
	volume_envelope 2, 8
	note A_, 1
	sound_loop 2, .loop5
	volume_envelope 11, 8
	note A_, 1
	vibrato 20, 2, 4
	duty_cycle 2
	volume_envelope 7, 8
	octave 4
	note D#, 1
	note_type 12, 10, 8
	note E_, 1
	volume_envelope 2, 8
	note E_, 1
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note A_, 2
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note A#, 2
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note A_, 2
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note B_, 1
	volume_envelope 2, 8
	note B_, 1
	volume_envelope 10, 8
	note B_, 1
	volume_envelope 2, 8
	note B_, 1
	volume_envelope 10, 8
	note A#, 2
	note B_, 1
	volume_envelope 2, 8
	note B_, 1
	volume_envelope 10, 8
	octave 5
	note D_, 2
	note C_, 1
	volume_envelope 2, 8
	note C_, 1
	volume_envelope 10, 8
	octave 4
	note B_, 2
	octave 5
	note D_, 1
	volume_envelope 2, 8
	note D_, 1
	volume_envelope 10, 8
	note C_, 2
	octave 4
	note E_, 1
	volume_envelope 2, 8
	note E_, 1
	volume_envelope 10, 8
	note F#, 2
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note A_, 2
	note B_, 1
	volume_envelope 2, 8
	note B_, 1
	volume_envelope 10, 8
	note A_, 2
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note F#, 3
	note F_, 1
	note E_, 1
	volume_envelope 2, 8
	note E_, 1
	volume_envelope 10, 8
	note F#, 2
	volume_envelope 2, 8
	note F#, 1
	rest 1
	volume_envelope 10, 8
	note G_, 2
	note_type 8, 10, 8
	octave 5
	note D_, 1
	volume_envelope 2, 8
	note D_, 1
	volume_envelope 10, 8
	note D_, 1
	volume_envelope 2, 8
	note D_, 1
	volume_envelope 10, 8
	note D_, 1
	volume_envelope 7, 8
	duty_cycle 3
	octave 3
	note D#, 1
	note_type 6, 10, 8
	note E_, 2
	volume_envelope 2, 8
	note E_, 2
	volume_envelope 10, 8
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note A_, 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note A#, 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note A_, 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note B_, 2
	volume_envelope 2, 8
	note B_, 2
	volume_envelope 10, 8
	note B_, 2
	volume_envelope 2, 8
	note B_, 2
	volume_envelope 10, 8
	note A#, 4
	note B_, 2
	volume_envelope 2, 8
	note B_, 2
	volume_envelope 10, 8
	octave 4
	note D_, 4
	note C_, 2
	volume_envelope 2, 8
	note C_, 2
	volume_envelope 10, 8
	octave 3
	note B_, 4
	octave 4
	note D_, 2
	volume_envelope 2, 8
	note D_, 2
.loop6:
	volume_envelope 11, 8
	octave 5
	note C_, 1
	volume_envelope 2, 8
	note C_, 1
	sound_loop 2, .loop6
	volume_envelope 11, 8
	note C_, 4
	volume_envelope 2, 8
	note C_, 2
	rest 2
.loop7:
	volume_envelope 11, 8
	note C_, 1
	volume_envelope 2, 8
	note C_, 1
	sound_loop 2, .loop7
.loop8:
	volume_envelope 11, 8
	note C#, 2
	volume_envelope 2, 8
	note C#, 2
	sound_loop 2, .loop8
	note_type 8, 11, 8
	note C#, 1
	volume_envelope 2, 8
	note C#, 1
	volume_envelope 11, 8
	octave 4
	note B_, 1
	volume_envelope 2, 8
	note B_, 1
	volume_envelope 11, 8
	octave 5
	note C#, 1
	volume_envelope 2, 8
	note C#, 1
	volume_envelope 10, 8
	note D_, 12
	volume_envelope 11, 8
	note F#, 12
	note_type 6, 10, 8
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	sound_call .sub1
	sound_loop 0, .mainLoop

.sub1:
	volume_envelope 10, 8
	octave 4
	note G_, 4
	volume_envelope 2, 8
	note G_, 2
	rest 2
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	transpose 0, 0
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	octave 5
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	octave 2
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	rest 4
	sound_ret

.sub2:
	note_type 6, 10, 8
	octave 4
	note G_, 2
	volume_envelope 2, 8
	note G_, 2
	volume_envelope 10, 8
	note G_, 4
	volume_envelope 2, 8
	note G_, 2
	rest 2
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	note G_, 1
	volume_envelope 2, 8
	note G_, 1
	volume_envelope 10, 8
	transpose 0, 0
	sound_ret

.sub3:
	note_type 8, 10, 8
	octave 2
	note D_, 6
.loop9:
	volume_envelope 10, 8
	octave 5
	note F#, 1
	volume_envelope 2, 8
	note F#, 1
	sound_loop 3, .loop9
	sound_ret

.sub4:
	octave 4
	note B_, 4
	note A#, 4
	note A_, 4
	note B_, 2
	volume_envelope 2, 8
	note B_, 2
	rest 4
	volume_envelope 10, 8
	sound_ret

Music_EndCredits_Ch3:
	note_type 8, 1, 2
	octave 1
	note D_, 1
	volume_envelope 2, 2
	note D_, 1
	note D_, 1
	note_type 12, 2, 2
	octave 2
	note D_, 16
	note_type 6, 3, 2
	octave 1
	note D_, 5
	rest 3
	note D_, 5
	rest 3
	volume_envelope 2, 2
	note D_, 3
	rest 1
	note_type 8, 1, 2
	octave 3
	note D_, 1
	volume_envelope 3, 2
	note D_, 1
	note D_, 1
	volume_envelope 1, 2
	note D_, 3
	octave 2
	note D_, 1
	volume_envelope 2, 2
	note D_, 1
	note D_, 1
	sound_call .sub1
	rest 2
	octave 1
	note G_, 2
	rest 6
.mainLoop:
	sound_call .sub1
	volume_envelope 3, 2
	octave 1
	note A_, 1
	note G#, 1
	volume_envelope 2, 2
	note G_, 2
	rest 2
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	sound_call .sub1
	rest 2
	volume_envelope 3, 2
	note G_, 4
	note F#, 1
	note F_, 1
	note E_, 1
	note D#, 1
	volume_envelope 2, 2
	octave 2
	note G_, 2
	rest 2
	note G_, 4
	rest 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note B_, 1
	rest 1
	note G_, 1
	rest 1
	note D_, 2
	note G_, 2
	octave 4
	note B_, 6
	rest 2
.loop:
	octave 1
	note G_, 2
	rest 2
	note G_, 4
	rest 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 2
	rest 2
	octave 2
	note G_, 4
	rest 4
	octave 1
	note G_, 1
	rest 1
	volume_envelope 3, 2
	note G_, 1
	rest 1
	volume_envelope 2, 2
	sound_loop 2, .loop
	octave 2
	note C_, 1
	rest 1
	note G_, 2
	note C_, 2
	octave 1
	note G_, 2
	octave 2
	note C_, 6
	rest 2
	note C#, 1
	rest 3
	note G_, 4
	note_type 8, 2, 2
	note C#, 2
	note G_, 2
	octave 3
	note C#, 2
	note_type 6, 2, 2
	octave 2
	note C#, 1
	note D_, 3
	note D_, 2
	rest 2
	note A_, 2
	rest 6
	octave 3
	note D_, 2
	note F#, 2
	octave 4
	note C_, 2
	note D_, 2
	note C#, 8
	sound_call .sub2
	octave 2
	note B_, 2
	rest 2
	note B_, 2
	note D#, 2
	octave 1
	note G_, 2
	note G_, 2
	sound_call .sub2
	octave 2
	note B_, 4
	rest 4
	octave 1
	note G_, 2
	note G_, 2
	octave 2
	note C_, 2
	rest 2
	octave 1
	note G_, 2
	rest 6
	octave 2
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note C#, 2
	rest 2
	note G_, 2
	rest 2
	octave 3
	note C#, 8
	octave 2
	note D_, 2
	rest 2
	note D_, 2
	rest 6
	note D_, 1
	rest 1
	note D_, 1
	rest 13
	note_type 8, 3, 2
	octave 3
	note D_, 1
	note D_, 1
	note D_, 1
	volume_envelope 2, 2
	octave 1
	note D_, 6
	octave 2
	note D_, 1
	rest 1
	octave 3
	note D_, 1
	rest 1
	octave 2
	note D_, 1
	rest 1
	volume_envelope 3, 2
	octave 3
	note D#, 6
	volume_envelope 2, 2
	octave 1
	note C#, 1
	rest 1
	note A#, 1
	rest 1
	octave 2
	note C#, 1
	rest 1
	octave 1
	note D_, 6
	octave 2
	note D#, 1
	rest 1
	note D#, 1
	rest 1
	note D#, 1
	rest 1
	volume_envelope 3, 2
	octave 3
	note D_, 6
	volume_envelope 2, 2
	octave 1
	note D_, 1
	rest 1
	note A_, 1
	rest 1
	note C#, 1
	rest 1
	note D_, 6
	octave 2
	note D_, 1
	rest 1
	octave 3
	note D_, 1
	rest 1
	octave 2
	note D_, 1
	rest 1
	volume_envelope 3, 2
	note D_, 6
	note D_, 1
	rest 1
	octave 3
	note D_, 1
	rest 1
	octave 2
	note D_, 1
	rest 1
	note D_, 6
	note D_, 1
	rest 1
	octave 3
	note D_, 1
	rest 1
	octave 2
	note D_, 1
	rest 1
	note_type 12, 1, 2
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note_type 8, 1, 2
	note D_, 1
	rest 1
	octave 4
	note D_, 1
	rest 1
	octave 3
	note D_, 1
	rest 1
	note_type 12, 2, 2
	octave 2
	note C_, 1
	rest 1
	note C_, 2
	rest 2
	note G_, 2
	note C#, 1
	rest 1
	note C#, 2
	note G_, 2
	note C#, 2
	note D_, 1
	rest 1
	note D_, 2
	rest 2
	note G_, 1
	rest 1
	note E_, 1
	rest 1
	note E_, 1
	rest 1
	note B_, 2
	note E_, 2
	note A_, 1
	rest 1
	note A_, 1
	rest 3
	octave 3
	note E_, 2
	octave 2
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 3
	note C_, 4
	octave 2
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note A_, 2
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note F#, 2
	note_type 8, 2, 2
	note A_, 1
	rest 1
	note A_, 1
	rest 1
	note A_, 1
	volume_envelope 3, 2
	note B_, 1
	octave 3
	note C_, 12
	note C#, 12
	note D_, 12
	note E_, 12
	note_type 6, 1, 2
	octave 2
	note C_, 1
	rest 1
	note G_, 1
	rest 1
	note C_, 4
	rest 4
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note C#, 2
	rest 2
	note C#, 2
	rest 2
	note_type 8, 1, 2
	note C#, 1
	rest 1
	note G_, 1
	rest 1
	note C#, 1
	rest 1
	volume_envelope 2, 2
	note A_, 12
	octave 3
	note D_, 12
	sound_call .sub1
	rest 2
	octave 1
	note G_, 2
	rest 6
	sound_loop 0, .mainLoop

.sub1:
	note_type 6, 2, 2
	octave 2
	note G_, 2
	rest 2
	note G_, 4
	rest 4
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 2
	rest 2
	octave 3
	note G_, 2
	sound_ret

.sub2:
	octave 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	octave 2
	note B_, 4
	rest 4
	octave 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	sound_ret

Music_EndCredits_Ch4:
	toggle_noise 1
	drum_speed 8
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_speed 12
	drum_note 12, 16
	rest 15
	drum_speed 6
	drum_note 2, 1
	drum_note 2, 1
.mainLoop:
	drum_speed 6
	sound_call .sub
	sound_loop 4, .mainLoop
	drum_note 5, 4
	drum_note 2, 8
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 4
	drum_note 3, 8
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 4
	drum_note 2, 8
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 4
	drum_note 2, 4
	drum_note 3, 4
	drum_note 3, 2
	drum_note 3, 2
	drum_note 5, 2
	drum_note 2, 2
	drum_note 3, 4
	drum_note 5, 8
	drum_note 5, 4
	drum_note 3, 4
	drum_speed 8
	drum_note 5, 2
	drum_note 3, 2
	drum_note 5, 2
	drum_speed 12
	drum_note 3, 1
	drum_note 2, 1
	drum_note 3, 2
	drum_note 3, 4
	drum_note 3, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_speed 6
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 5, 2
	drum_note 3, 2
	drum_note 2, 8
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 4
	drum_note 3, 4
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 5, 4
	drum_note 3, 8
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 2
	drum_note 3, 2
	drum_note 5, 4
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 5, 4
	drum_note 3, 8
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 4
	drum_note 3, 12
	sound_call .sub
.loop:
	drum_note 12, 8
	drum_speed 8
	drum_note 5, 2
	drum_note 2, 2
	drum_note 3, 2
	drum_note 5, 3
	drum_note 3, 3
	drum_speed 6
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	sound_loop 3, .loop
	drum_note 3, 4
	drum_note 2, 4
	drum_speed 8
	drum_note 5, 2
	drum_note 2, 2
	drum_note 3, 2
	drum_note 5, 3
	drum_note 3, 3
	drum_note 5, 2
	drum_note 2, 2
	drum_note 3, 2
	drum_note 3, 3
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 5, 3
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 5, 3
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_speed 6
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 4
	drum_note 2, 4
	drum_note 5, 2
	drum_note 2, 2
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 4
	drum_note 2, 4
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 5, 4
	drum_note 2, 2
	drum_note 3, 2
	drum_note 12, 8
	drum_note 5, 4
	drum_speed 8
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_speed 12
	drum_note 12, 4
	drum_note 5, 2
	drum_note 2, 2
	drum_note 5, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 2, 1
	drum_note 5, 2
	drum_note 2, 2
	drum_speed 8
	drum_note 5, 2
	drum_note 2, 2
	drum_note 3, 2
	drum_speed 12
	drum_note 12, 16
	rest 16
	drum_note 5, 1
	drum_note 3, 1
	drum_note 5, 4
	drum_note 5, 1
	drum_note 3, 1
	drum_note 5, 2
	drum_note 5, 2
	drum_speed 8
	drum_note 5, 2
	drum_note 3, 2
	drum_note 5, 2
	drum_speed 6
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_speed 8
	drum_note 5, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_note 12, 12
	sound_loop 0, .mainLoop

.sub:
	drum_note 5, 4
	drum_note 2, 8
	drum_note 3, 2
	drum_note 2, 2
	drum_note 5, 4
	drum_note 3, 4
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	sound_ret
