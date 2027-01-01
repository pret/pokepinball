Music_WhackTheDugtrio:
	channel_count 4
	channel 1, Music_WhackTheDugtrio_Ch1
	channel 2, Music_WhackTheDugtrio_Ch2
	channel 3, Music_WhackTheDugtrio_Ch3
	channel 4, Music_WhackTheDugtrio_Ch4

Music_WhackTheDugtrio_Ch1:
	tempo 144
	volume 7, 7
	note_type 12, 8, 3
	rest 16
	duty_cycle 2
.mainLoop:
	rest 16
	rest 12
	note_type 6, 7, 3
	octave 4
	note F_, 1
	volume_envelope 4, 3
	note F_, 1
	volume_envelope 7, 3
	note F#, 1
	volume_envelope 4, 3
	note F#, 1
	rest 2
	volume_envelope 7, 3
	note G_, 1
	volume_envelope 4, 3
	note G_, 1
	note_type 12, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 9
	note_type 6, 7, 3
	octave 5
	note E_, 1
	rest 1
	note C_, 1
	rest 1
	octave 4
	note A#, 1
	rest 1
	note G_, 1
	rest 1
	note E_, 1
	rest 1
	note G_, 1
	rest 1
	octave 5
	note C_, 1
	rest 1
	note_type 12, 8, 3
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	sound_loop 0, .mainLoop

Music_WhackTheDugtrio_Ch2:
	duty_cycle 2
	pitch_offset 1
	note_type 12, 11, 3
	rest 12
	note_type 6, 8, 3
	octave 3
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	volume_envelope 8, 3
	octave 4
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	volume_envelope 8, 3
	octave 3
	note E_, 1
	volume_envelope 5, 3
	note E_, 1
	volume_envelope 8, 3
	octave 4
	note E_, 1
	volume_envelope 5, 3
	note E_, 1
.mainLoop:
	force_stereo_panning TRUE, TRUE
	note_type 12, 11, 3
	rest 16
	rest 8
	sound_call .sub1
	volume_envelope 8, 3
	octave 5
	note C#, 1
	volume_envelope 5, 3
	note C#, 1
	volume_envelope 8, 3
	note D_, 1
	volume_envelope 3, 3
	note D_, 1
	rest 2
	volume_envelope 8, 3
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	note_type 12, 11, 3
	rest 16
	rest 8
	sound_call .sub2
	sound_call .sub3
	force_stereo_panning TRUE, TRUE
	sound_call .sub4
	transpose 0, 4
	force_stereo_panning TRUE, FALSE
	sound_call .sub5
	force_stereo_panning FALSE, TRUE
	sound_call .sub6
	transpose 0, 0
	sound_call .sub3
	force_stereo_panning TRUE, TRUE
	sound_call .sub5
	sound_call .sub6
	volume_envelope 8, 3
	rest 2
	octave 6
	note C_, 1
	rest 1
	octave 5
	note A#, 1
	rest 1
	note G_, 1
	rest 1
	volume_envelope 4, 3
	note C_, 1
	rest 1
	volume_envelope 5, 3
	octave 4
	note A#, 1
	rest 1
	volume_envelope 6, 3
	octave 5
	note C_, 1
	rest 1
	volume_envelope 7, 3
	note E_, 1
	rest 1
	sound_call .sub3
	force_stereo_panning FALSE, TRUE
	sound_call .sub4
	transpose 0, 4
	force_stereo_panning TRUE, FALSE
	sound_call .sub5
	sound_call .sub6
	transpose 0, 0
	sound_call .sub3
	force_stereo_panning TRUE, TRUE
	volume_envelope 8, 3
	octave 1
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	volume_envelope 8, 3
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	volume_envelope 8, 3
	octave 2
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	volume_envelope 8, 3
	octave 1
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	volume_envelope 8, 3
	octave 2
	note C#, 1
	volume_envelope 5, 3
	note C#, 1
	volume_envelope 8, 3
	note D_, 1
	volume_envelope 5, 3
	note D_, 1
	rest 2
	volume_envelope 8, 3
	note D#, 1
	volume_envelope 5, 3
	note D#, 1
	transpose 0, 1
	sound_call .sub2
	transpose 0, 0
	sound_call .sub7
	force_stereo_panning TRUE, FALSE
	sound_call .sub8
	transpose 0, 14
	force_stereo_panning FALSE, TRUE
	sound_call .sub1
	transpose 0, 10
	sound_call .sub1
	force_stereo_panning TRUE, TRUE
	transpose 0, 0
	sound_call .sub9
	force_stereo_panning TRUE, FALSE
	octave 3
	note B_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	note C#, 1
	rest 1
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 1
	rest 1
	octave 3
	note B_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 1
	rest 1
	octave 3
	note B_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	note G_, 1
	rest 1
	transpose 0, 0
	sound_call .sub7
	sound_call .sub8
	force_stereo_panning FALSE, TRUE
	transpose 0, 14
	sound_call .sub1
	transpose 0, 10
	sound_call .sub1
	transpose 0, 0
	sound_call .sub9
	force_stereo_panning TRUE, TRUE
	volume_envelope 8, 3
	octave 1
	note C_, 1
	rest 1
	octave 6
	note C_, 1
	volume_envelope 5, 3
	octave 5
	note G_, 1
	volume_envelope 8, 3
	note A#, 1
	rest 1
	note G_, 1
	volume_envelope 5, 3
	note C_, 1
	note E_, 1
	rest 1
	volume_envelope 8, 3
	note C_, 1
	volume_envelope 5, 3
	octave 4
	note G_, 1
	volume_envelope 8, 3
	note A#, 1
	rest 1
	note G_, 1
	volume_envelope 5, 3
	note C_, 1
	volume_envelope 8, 3
	note E_, 1
	rest 1
	note C_, 1
	volume_envelope 5, 3
	octave 3
	note G_, 1
	volume_envelope 8, 3
	note A#, 1
	rest 1
	note G_, 1
	volume_envelope 5, 3
	note E_, 1
	force_stereo_panning TRUE, FALSE
	sound_call .sub1
	sound_loop 0, .mainLoop

.sub1:
	note_type 6, 8, 3
	octave 1
	note B_, 1
	volume_envelope 5, 3
	octave 2
	note C_, 1
	sound_loop 4, .sub1
	sound_ret

.sub2:
	note_type 6, 3, 3
	octave 2
	note G_, 1
	note G#, 1
	note A_, 1
	note A#, 1
	note B_, 1
	octave 3
	note C_, 1
	note C#, 1
	note D_, 1
	note D#, 1
	volume_envelope 4, 3
	note E_, 1
	volume_envelope 5, 3
	note F_, 1
	volume_envelope 6, 3
	note F#, 1
	volume_envelope 7, 3
	note G_, 1
	volume_envelope 8, 3
	note G#, 1
	volume_envelope 9, 3
	note A_, 1
	volume_envelope 10, 3
	note A#, 1
	sound_ret

.sub3:
	force_stereo_panning TRUE, FALSE
	volume_envelope 8, 3
	octave 3
	note F_, 1
	note B_, 1
	volume_envelope 5, 3
	note F_, 1
	note B_, 1
	volume_envelope 8, 3
	note F_, 1
	octave 4
	note C_, 1
	volume_envelope 5, 3
	octave 3
	note F_, 1
	octave 4
	note C_, 1
	volume_envelope 8, 3
	octave 3
	note B_, 1
	octave 4
	note F_, 1
	volume_envelope 5, 3
	octave 3
	note B_, 1
	octave 4
	note F_, 1
	volume_envelope 8, 3
	octave 3
	note F_, 1
	note B_, 1
	volume_envelope 5, 3
	note F_, 1
	note B_, 1
	force_stereo_panning FALSE, TRUE
	volume_envelope 8, 3
	note F_, 1
	octave 4
	note C_, 1
	volume_envelope 5, 3
	octave 3
	note F_, 1
	octave 4
	note C_, 1
	volume_envelope 8, 3
	octave 3
	note B_, 1
	octave 4
	note F_, 1
	volume_envelope 5, 3
	octave 3
	note B_, 1
	octave 4
	note F_, 1
	volume_envelope 8, 3
	octave 3
	note F_, 1
	note B_, 1
	volume_envelope 5, 3
	note F_, 1
	note B_, 1
	volume_envelope 8, 3
	note F_, 1
	octave 4
	note C_, 1
	volume_envelope 5, 3
	octave 3
	note F_, 1
	octave 4
	note C_, 1
	sound_ret

.sub4:
	volume_envelope 8, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 5, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 8, 3
	octave 3
	note G#, 1
	octave 4
	note D_, 1
	volume_envelope 5, 3
	octave 3
	note G#, 1
	octave 4
	note D_, 1
	volume_envelope 8, 3
	octave 3
	note F_, 1
	octave 4
	note C#, 1
	volume_envelope 5, 3
	octave 3
	note F_, 1
	octave 4
	note C#, 1
	volume_envelope 8, 3
	note C#, 1
	note G_, 1
	volume_envelope 5, 3
	note C#, 1
	note G_, 1
	sound_ret

.sub5:
	volume_envelope 7, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 6, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 5, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 4, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	sound_ret

.sub6:
	volume_envelope 3, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 4, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 5, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	volume_envelope 6, 3
	octave 3
	note A_, 1
	octave 4
	note D#, 1
	sound_ret

.sub7:
	volume_envelope 8, 3
	octave 4
	note C_, 1
	rest 1
	octave 1
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	octave 3
	note B_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	octave 1
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	octave 3
	note B_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	sound_ret

.sub8:
	octave 1
	note G_, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	octave 4
	note C#, 1
	rest 1
	note D_, 1
	rest 1
	octave 1
	note G_, 1
	rest 1
	octave 2
	note F_, 1
	rest 1
	octave 4
	note C#, 1
	rest 1
	note D_, 1
	rest 1
	sound_ret

.sub9:
	volume_envelope 8, 3
	octave 4
	note C_, 1
	rest 1
	octave 1
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	octave 3
	note B_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	note E_, 1
	rest 1
	octave 1
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	octave 4
	note C_, 1
	rest 1
	octave 2
	note C_, 1
	rest 1
	note C_, 1
	rest 1
	octave 4
	note E_, 1
	rest 1
	note G_, 1
	rest 1
	sound_ret

Music_WhackTheDugtrio_Ch3:
	note_type 6, 1, 2
	octave 1
	note A_, 1
	rest 1
	octave 2
	note A_, 1
	rest 1
	octave 1
	note A#, 1
	rest 1
	octave 2
	note A#, 1
	rest 1
	octave 1
	note B_, 1
	rest 1
	octave 2
	note B_, 1
	rest 1
	note C_, 1
	rest 1
	octave 3
	note C_, 1
	rest 1
	octave 2
	note C#, 1
	volume_envelope 3, 2
	note C#, 1
	volume_envelope 1, 2
	octave 3
	note C#, 1
	volume_envelope 3, 2
	note C#, 1
	volume_envelope 1, 2
	octave 2
	note D_, 1
	volume_envelope 3, 2
	note D_, 1
	volume_envelope 1, 2
	octave 3
	note D_, 1
	volume_envelope 3, 2
	note D_, 1
	volume_envelope 1, 2
	octave 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 3
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 2
	note E_, 1
	volume_envelope 3, 2
	note E_, 1
	volume_envelope 1, 2
	octave 3
	note E_, 1
	volume_envelope 3, 2
	note E_, 1
.mainLoop:
	transpose 0, 2
	sound_call .sub1
	transpose 0, 0
	sound_call .sub1
	transpose 0, 2
	sound_call .sub2
	transpose 0, 0
	sound_call .sub3
	sound_call .sub2
	sound_call .sub3
	transpose 0, 2
	sound_call .sub2
	transpose 0, 0
	sound_call .sub3
	sound_call .sub2
	sound_call .sub3
	transpose 0, 2
	sound_call .sub2
	transpose 0, 0
	sound_call .sub3
	volume_envelope 1, 2
	octave 1
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 1
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 2
	note C#, 1
	volume_envelope 3, 2
	note C#, 1
	volume_envelope 1, 2
	note D_, 1
	volume_envelope 3, 2
	note D_, 1
	rest 2
	volume_envelope 1, 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 1
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	rest 6
	volume_envelope 1, 2
	note B_, 1
	octave 2
	note C_, 1
	volume_envelope 3, 2
	octave 1
	note B_, 1
	octave 2
	note C_, 1
	volume_envelope 1, 2
	octave 1
	note B_, 1
	octave 2
	note C_, 1
	volume_envelope 3, 2
	octave 1
	note B_, 1
	octave 2
	note C_, 1
	transpose 0, 2
	sound_call .sub2
	transpose 0, 0
	sound_call .sub3
	sound_call .sub2
	sound_call .sub3
	transpose 0, 2
	sound_call .sub2
	transpose 0, 0
	sound_call .sub3
	volume_envelope 2, 2
	octave 4
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	volume_envelope 3, 2
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	volume_envelope 2, 2
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	note C#, 1
	note G_, 1
	sound_call .sub4
	transpose 0, 4
	sound_call .sub5
	transpose 0, 0
	sound_call .sub5
	transpose 0, 4
	sound_call .sub5
	transpose 0, 0
	volume_envelope 1, 2
	note F#, 1
	note G_, 1
	volume_envelope 3, 2
	note F#, 1
	note G_, 1
	volume_envelope 1, 2
	note F#, 1
	note F_, 1
	note E_, 1
	note D#, 1
	volume_envelope 2, 2
	sound_call .sub4
	octave 2
	note C_, 1
	rest 1
	octave 5
	note E_, 1
	rest 1
	note C_, 1
	rest 1
	octave 4
	note A#, 1
	rest 1
	note G_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 1
	rest 1
	octave 3
	note A#, 1
	rest 1
	note G_, 1
	rest 1
	note E_, 1
	rest 1
	note C_, 1
	rest 1
	octave 2
	note A#, 1
	rest 1
	transpose 0, 4
	sound_call .sub5
	sound_loop 0, .mainLoop

.sub1:
	volume_envelope 1, 2
	octave 1
	note D#, 1
	rest 1
	note D#, 1
	rest 1
	octave 2
	note D#, 1
	rest 1
	octave 1
	note D#, 1
	rest 1
	octave 2
	note C#, 1
	rest 1
	note D_, 1
	rest 3
	note D#, 1
	rest 1
	volume_envelope 2, 2
	octave 1
	note D#, 1
	rest 1
	note D#, 1
	rest 1
	octave 2
	note D#, 1
	rest 1
	octave 1
	note D#, 1
	rest 1
	octave 2
	note C#, 1
	rest 1
	note D_, 1
	rest 3
	note D#, 1
	rest 1
	sound_ret

.sub2:
	volume_envelope 1, 2
	octave 1
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 1
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 2
	note C#, 1
	volume_envelope 3, 2
	note C#, 1
	volume_envelope 1, 2
	note D_, 1
	volume_envelope 3, 2
	note D_, 1
	rest 2
	volume_envelope 1, 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 1
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 1
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	volume_envelope 1, 2
	octave 2
	note D#, 1
	volume_envelope 3, 2
	note D#, 1
	sound_ret

.sub3:
	volume_envelope 1, 2
	octave 1
	note E_, 1
	volume_envelope 3, 2
	note E_, 1
	volume_envelope 1, 2
	octave 2
	note E_, 1
	volume_envelope 3, 2
	note E_, 1
	sound_ret

.sub4:
	octave 3
	note E_, 1
	rest 5
	note E_, 1
	rest 3
	note E_, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 1
	rest 1
	octave 4
	note C_, 1
	rest 5
	octave 3
	note E_, 1
	rest 5
	note D#, 1
	rest 1
	note E_, 1
	rest 1
	rest 4
	note G_, 1
	rest 1
	note A_, 1
	rest 5
	note G_, 1
	rest 1
	note A_, 1
	rest 16
	rest 1
	note E_, 1
	rest 5
	note E_, 1
	rest 3
	note E_, 1
	rest 1
	note D#, 1
	rest 1
	note E_, 1
	rest 1
	octave 4
	note C_, 1
	rest 5
	octave 3
	note E_, 1
	rest 5
	note G_, 1
	rest 1
	octave 4
	note E_, 1
	rest 1
	sound_ret

.sub5:
	volume_envelope 1, 2
	octave 1
	note F#, 1
	note G_, 1
	volume_envelope 3, 2
	note F#, 1
	note G_, 1
	volume_envelope 1, 2
	note F#, 1
	note G_, 1
	volume_envelope 3, 2
	note F#, 1
	note G_, 1
	sound_ret

Music_WhackTheDugtrio_Ch4:
	toggle_noise 1
	drum_speed 12
	drum_note 1, 8
	drum_speed 8
	drum_note 3, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_speed 12
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 3, 1
.mainLoop:
	sound_call .sub1
	sound_loop 7, .mainLoop
	sound_call .sub2
	sound_call .sub1
	sound_call .sub1
	sound_call .sub1
	sound_call .sub2
.loop:
	sound_call .sub1
	sound_loop 8, .loop
	sound_loop 0, .mainLoop

.sub1:
	drum_note 4, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 4, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 4, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 4, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 7, 1
	sound_ret

.sub2:
	drum_note 4, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 4, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 7, 1
	drum_note 4, 1
	drum_note 3, 1
	drum_note 3, 1
	drum_note 4, 1
	drum_note 2, 1
	drum_note 2, 1
	drum_note 3, 1
	drum_note 3, 1
	sound_ret
