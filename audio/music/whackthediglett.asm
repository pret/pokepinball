Music_WhackTheDiglett:
	channel_count 4
	channel 1, Music_WhackTheDiglett_Ch1
	channel 2, Music_WhackTheDiglett_Ch2
	channel 3, Music_WhackTheDiglett_Ch3
	channel 4, Music_WhackTheDiglett_Ch4

Music_WhackTheDiglett_Ch1:
	tempo 208
	volume 7, 7
	note_type 6, 7, 3
	duty_cycle 2
	rest 8
	octave 6
	note C_, 2
	octave 2
	note G_, 1
	rest 1
	note A_, 1
	rest 1
	note G_, 1
	rest 1
	note A#, 1
	rest 1
	note G_, 1
	rest 1
	note B_, 1
	rest 1
	note G_, 1
	rest 1
.mainLoop:
	duty_cycle 3
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
	sound_call .sub2
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
	octave 2
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 3
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 2
	rest 2
	octave 4
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note_type 12, 7, 3
	rest 16
	rest 16
	rest 16
	rest 16
	note_type 6, 7, 3
	duty_cycle 0
.loop1:
	octave 2
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 3
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	sound_loop 2, .loop1
.loop2:
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 3
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	sound_loop 2, .loop2
	sound_loop 0, .mainLoop

.sub1:
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 3
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 3
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	sound_ret

.sub2:
	octave 2
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 3
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 3
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	sound_ret

Music_WhackTheDiglett_Ch2:
	note_type 6, 11, 3
	vibrato 9, 3, 4
	duty_cycle 2
	pitch_offset 1
	rest 8
	octave 5
	note C_, 2
	duty_cycle 3
	octave 2
	note C_, 1
	rest 1
	note C#, 1
	rest 1
	note C_, 1
	rest 1
	note D#, 1
	rest 1
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 1
	rest 1
.mainLoop:
	duty_cycle 2
	volume_envelope 11, 3
	sound_call .sub
	octave 3
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 4
	note G_, 1
	note G#, 3
	note F_, 6
	rest 2
	note D_, 1
	rest 1
	note G#, 1
	rest 1
	note D_, 1
	rest 1
	note G_, 1
	rest 1
	note D_, 1
	rest 1
	note F#, 1
	rest 1
	octave 3
	note A#, 1
	rest 1
	note B_, 1
	rest 1
	sound_call .sub
	octave 3
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 4
	note G_, 1
	note G#, 3
	note F_, 6
	rest 2
	note D_, 1
	rest 1
	octave 5
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	octave 4
	note D_, 1
	rest 1
	octave 5
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	octave 4
	note D_, 1
	rest 1
	octave 5
	note D_, 1
	rest 1
	volume_envelope 9, 2
	duty_cycle 0
.loop1:
	octave 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	octave 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	note D#, 3
	rest 1
	note D#, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	octave 1
	note B_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	sound_loop 2, .loop1
.loop2:
	octave 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	note G#, 3
	rest 1
	note G#, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note E_, 1
	rest 1
	note F_, 1
	rest 1
	sound_loop 2, .loop2
	duty_cycle 2
.loop3:
	octave 3
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 3
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	sound_loop 2, .loop3
.loop4:
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 3
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	sound_loop 2, .loop4
	sound_loop 0, .mainLoop

.sub:
	octave 3
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note B_, 1
	octave 4
	note C_, 3
	octave 3
	note F_, 6
	rest 2
	note G#, 1
	rest 1
	note F_, 1
	rest 1
	note B_, 1
	rest 1
	octave 4
	note C_, 2
	rest 2
	octave 3
	note D#, 2
	rest 2
	volume_envelope 11, 8
	note C_, 2
	volume_envelope 11, 3
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	note B_, 1
	octave 4
	note C_, 3
	octave 3
	note F_, 6
	rest 2
	note G#, 1
	rest 1
	note F_, 1
	rest 1
	note B_, 1
	rest 1
	octave 4
	note C_, 2
	rest 2
	note D#, 2
	note D_, 1
	rest 1
	note C_, 2
	octave 3
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 4
	note G_, 1
	note G#, 3
	note F_, 6
	rest 2
	note G#, 1
	rest 1
	note F_, 1
	rest 1
	note B_, 1
	rest 1
	octave 5
	note C_, 2
	rest 2
	octave 4
	note D#, 2
	note D_, 1
	rest 1
	note C_, 2
	sound_ret

Music_WhackTheDiglett_Ch3:
	note_type 6, 2, 2
	rest 8
	octave 4
	note E_, 2
	octave 1
	note C_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note D#, 1
	rest 1
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 1
	rest 1
.mainLoop:
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
	sound_call .sub2
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
	octave 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	note G#, 2
	note D_, 1
	rest 1
	note G#, 1
	rest 1
	octave 3
	note G#, 1
	rest 1
	octave 2
	note D_, 1
	rest 1
	note G#, 1
	rest 1
	octave 3
	note G#, 1
	rest 1
	octave 2
	note D_, 1
	rest 1
	octave 3
	note G#, 1
	rest 1
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
	sound_call .sub2
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
	sound_call .sub2
	sound_loop 0, .mainLoop

.sub1:
	octave 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	octave 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	note D#, 3
	rest 1
	note D#, 1
	rest 1
	note D_, 1
	rest 1
	note D_, 1
	rest 1
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	octave 1
	note B_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	sound_ret

.sub2:
	octave 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	octave 1
	note A#, 1
	rest 1
	note A#, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	note G#, 3
	rest 1
	note G#, 1
	rest 1
	note G_, 1
	rest 1
	note G_, 1
	rest 1
	note F_, 1
	rest 1
	note F_, 1
	rest 1
	note E_, 1
	rest 1
	note F_, 1
	rest 1
	sound_ret

Music_WhackTheDiglett_Ch4:
	toggle_noise 0
	drum_speed 6
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_note 3, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 2, 2
	drum_note 2, 2
	drum_note 2, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 3, 2
.mainLoop:
	sound_call .sub1
	sound_call .sub2
	sound_call .sub1
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
	sound_call .sub1
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 3, 1
	drum_note 3, 1
	drum_note 3, 2
	sound_call .sub1
	sound_call .sub2
	sound_call .sub1
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 3, 2
	sound_call .sub1
	sound_call .sub2
	sound_call .sub1
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	sound_loop 0, .mainLoop

.sub1:
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 4, 4
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	sound_ret

.sub2:
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 2
	drum_note 4, 4
	drum_note 4, 2
	drum_note 3, 2
	drum_note 3, 2
	drum_note 4, 2
	drum_note 4, 2
	drum_note 3, 1
	drum_note 3, 1
	drum_note 3, 2
	sound_ret
