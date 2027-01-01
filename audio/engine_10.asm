InitSound_Bank10:
	push hl
	push de
	push bc
	push af
	call MusicOff_Bank10
	ld hl, wChannel1
	ld de, wMusicRAMEnd - wChannel1
.clearLoop
	xor a
	ld [hli], a
	dec de
	ld a, e
	or d
	jr nz, .clearLoop
	ld hl, rNR50
	xor a
	ld [hli], a
	ld [hli], a
	ld a, $80
	ld [hli], a
	ld hl, rNR10
	ld e, $4
.loop
	xor a
	ld [hli], a
	ld [hli], a
	ld a, $8
	ld [hli], a
	xor a
	ld [hli], a
	ld a, $80
	ld [hli], a
	dec e
	jr nz, .loop
	ld a, $8
	ld [wPitchSweep], a
	ld a, $77
	ld [wVolume], a
	call MusicOn_Bank10
	pop af
	pop bc
	pop de
	pop hl
	ret

LoadChannel_Bank10:
	ld a, [de]
	inc de
	and $7
	ld [wCurLoadingChannel], a
	ld c, a
	ld b, $0
	ld hl, ChannelPointers_Bank10
	add hl, bc
	add hl, bc
	ld c, [hl]
	inc hl
	ld b, [hl]
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	res SOUND_CHANNEL_ON, [hl]
	push de
	xor a
	ld hl, CHANNEL_MUSIC_ID
	add hl, bc
	ld e, CHANNEL_STRUCT_LENGTH
.loop
	ld [hli], a
	dec e
	jr nz, .loop
	ld hl, CHANNEL_TEMPO
	add hl, bc
	xor a
	ld [hli], a
	inc a
	ld [hl], a
	ld hl, CHANNEL_NOTE_LENGTH
	add hl, bc
	ld [hl], a
	pop de
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld [hl], a
	inc de
	ld hl, CHANNEL_MUSIC_ID
	add hl, bc
	ld a, [wMusicID]
	ld [hli], a
	ld a, [wMusicID + 1]
	ld [hl], a
	ret

; 4008b
; Junk bytes that pad PlaySong to a $10-aligned address.
	db $d8, $d9, $da, $53, $30

PlaySong_Bank10:
	push de
	call InitSound_Bank10
	pop de
	call MusicOff_Bank10
	ld hl, wMusicID
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, SongHeaderPointers_Bank10
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [de]
	rlca
	rlca
	and $3
	inc a
.loop
	push af
	call LoadChannel_Bank10
	call StartChannel_Bank10
	pop af
	dec a
	jr nz, .loop
	call MusicOn_Bank10
	ret

; 400bb
; Junk bytes that pad PlaySoundEffect to a $10-aligned address.
	db $2e, $3d, $3e, $0d, $0e

PlaySoundEffect_Bank10:
	call MusicOff_Bank10
	ld hl, wMusicID
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, SoundEffects_Bank10
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [de]
	rlca
	rlca
	and $3
	inc a
.loop
	push af
	call LoadChannel_Bank10
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	set SOUND_SFX, [hl]
	call StartChannel_Bank10
	pop af
	dec a
	jr nz, .loop
	call MusicOn_Bank10
	ret

; Junk bytes that pad PlayCry to a $10-aligned address.
	db $77, $EF, $F0, $F1

PlayCry_Bank10:
; Plays a Pokemon cry.
; Input: e = mon id
	call MusicOff_Bank10
	ld a, e
	and a
	ret z
	dec e
	ld d, $0
	ld hl, CryData_Bank10
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]  ; de = base cry id
	inc hl
	ld a, [hli]
	ld [wCryPitch], a
	ld a, [hli]
	ld [wCryPitch + 1], a  ; dea8 = cry pitch
	ld a, [hli]
	ld [wCryLength], a
	ld a, [hl]
	ld [wCryLength + 1], a  ; deaa = cry length
	ld hl, wMusicID
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, CryBasePointers_Bank10
	add hl, de
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [de]
	rlca
	rlca
	and $3
	inc a
.loop
	push af
	call LoadChannel_Bank10
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	set SOUND_CRY, [hl]
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_PITCH_OFFSET, [hl]
	ld hl, CHANNEL_PITCH_OFFSET
	add hl, bc
	ld a, [wCryPitch]
	ld [hli], a
	ld a, [wCryPitch + 1]
	ld [hl], a
	ld a, [wCurChannel]
	and $3
	cp $3
	jr nc, .start
	ld hl, CHANNEL_TEMPO
	add hl, bc
	ld a, [wCryLength]
	ld [hli], a
	ld a, [wCryLength + 1]
	ld [hl], a
.start
	call StartChannel_Bank10
	pop af
	dec a
	jr nz, .loop
	ld a, [wLastVolume]
	and a
	jr nz, .end
	ld a, [wVolume]
	ld [wLastVolume], a
	ld a, $77
	ld [wVolume], a
.end
	ld a, $1
	ld [wSFXPriority], a
	call MusicOn_Bank10
	ret

; 0x4017c
; Junk bytes that pad UpdateSound to a $10-aligned address.
	db $EE, $CD, $51, $30

UpdateSound_Bank10:
	ld a, [wMusicPlaying]
	and a
	ret z
	xor a
	ld [wCurChannel], a
	ld [wSoundOutput], a
	ld bc, wChannel1
.loop
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_CHANNEL_ON, [hl]
	jp z, .nextChannel
	ld hl, CHANNEL_NOTE_DURATION
	add hl, bc
	ld a, [hl]
	cp $2
	jr c, .noteOver
	dec [hl]
	jr .continueSoundUpdate

.noteOver
	ld hl, CHANNEL_VIBRATO_DELAY
	add hl, bc
	ld a, [hl]
	ld hl, CHANNEL_VIBRATO_DELAY_COUNT
	add hl, bc
	ld [hl], a
	ld hl, CHANNEL_NOTE_CUTOFF_DELAY
	add hl, bc
	ld a, [hl]
	ld hl, CHANNEL_NOTE_CUTOFF_DELAY_COUNT
	add hl, bc
	ld [hl], a
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	res SOUND_PITCH_SLIDE, [hl]
	call ParseMusic_Bank10
.continueSoundUpdate
	ld hl, CHANNEL_DUTY_CYCLE
	add hl, bc
	ld a, [hli]
	ld [wCurTrackDuty], a
	ld a, [hli]
	ld [wCurTrackVolumeEnvelope], a
	ld a, [hli]
	ld [wCurTrackFrequency], a
	ld a, [hl]
	ld [wCurTrackFrequency + 1], a
	call GeneralHandler_Bank10
	call HandleNoise_Bank10
	ld a, [wSFXPriority]
	and a
	jr z, .next
	ld a, [wCurChannel]
	cp $4
	jr nc, .sfxChannel
	ld hl, wChannel5Flags1
	bit SOUND_CHANNEL_ON, [hl]
	jr nz, .restNote
	ld hl, wChannel6Flags1
	bit SOUND_CHANNEL_ON, [hl]
	jr nz, .restNote
	ld hl, wChannel7Flags1
	bit SOUND_CHANNEL_ON, [hl]
	jr nz, .restNote
	ld hl, wChannel8Flags1
	bit SOUND_CHANNEL_ON, [hl]
	jr z, .next
.restNote
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_REST, [hl]
.next
	ld a, [wCurChannel]
	cp $4
	jr nc, .sfxChannel
	ld hl, CHANNEL_STRUCT_LENGTH * NUM_MUSIC_CHANS + CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_CHANNEL_ON, [hl]
	jr nz, .soundChannelOn
.sfxChannel
	call UpdateChannels_Bank10
	ld hl, CHANNEL_TRACKS
	add hl, bc
	ld a, [wSoundOutput]
	or [hl]
	ld [wSoundOutput], a
.soundChannelOn
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	xor a
	ld [hl], a
.nextChannel
	ld hl, CHANNEL_STRUCT_LENGTH
	add hl, bc
	ld c, l
	ld b, h
	ld a, [wCurChannel]
	inc a
	ld [wCurChannel], a
	cp $8
	jp nz, .loop
	call FadeMusic_Bank10
	ld a, [wVolume]
	ldh [rNR50], a
	ld a, [wSoundOutput]
	ldh [rNR51], a
	ret

UpdateChannels_Bank10:
	ld hl, UpdateChannels_ChannelFunctions_Bank10
	ld a, [wCurChannel]
	and $7
	add a
	ld e, a
	ld d, $0
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

UpdateChannels_ChannelFunctions_Bank10:
	dw UpdateChannels_Channel1_Bank10
	dw UpdateChannels_Channel2_Bank10
	dw UpdateChannels_Channel3_Bank10
	dw UpdateChannels_Channel4_Bank10
	dw UpdateChannels_Channel1_Bank10
	dw UpdateChannels_Channel2_Bank10
	dw UpdateChannels_Channel3_Bank10
	dw UpdateChannels_Channel4_Bank10

UpdateChannels_Channel1_Bank10:
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	bit NOTE_PITCH_SWEEP, [hl]
	jr z, .noPitchSweep
	ld a, [wPitchSweep]
	ldh [rNR10], a
.noPitchSweep
	bit NOTE_REST, [hl]
	jr nz, .ch1Rest
	bit NOTE_NOISE_SAMPLING, [hl]
	jr nz, .ch1NoiseSampling
	bit NOTE_VIBRATO_OVERRIDE, [hl]
	jr nz, .ch1VibratoOverride
	bit NOTE_FREQ_OVERRIDE, [hl]
	jr z, .ch1CheckEnvOverride
	ld a, [wCurTrackFrequency]
	ldh [rNR13], a
	ld a, [wCurTrackFrequency + 1]
	ldh [rNR14], a
.ch1CheckEnvOverride
	bit NOTE_ENV_OVERRIDE, [hl]
	jr z, .ch1CheckDutyOverride
	ld a, [wCurTrackVolumeEnvelope]
	ldh [rNR12], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR14], a
.ch1CheckDutyOverride
	bit NOTE_DUTY_OVERRIDE, [hl]
	ret z
	ld a, [wCurTrackDuty]
	ld d, a
	ldh a, [rNR11]
	and $3f
	or d
	ldh [rNR11], a
	ret

.ch1VibratoOverride
	ld a, [wCurTrackFrequency]
	ldh [rNR13], a
	ret

.ch1Rest
	ld a, $8
	ldh [rNR12], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR14], a
	ret

.ch1NoiseSampling
	ld hl, wCurTrackDuty
	ld a, $3f
	or [hl]
	ldh [rNR11], a
	ld a, [wCurTrackVolumeEnvelope]
	ldh [rNR12], a
	ld a, [wCurTrackFrequency]
	ldh [rNR13], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR14], a
	ret

UpdateChannels_Channel2_Bank10:
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	bit NOTE_REST, [hl]
	jr nz, .ch2Rest
	bit NOTE_NOISE_SAMPLING, [hl]
	jr nz, .ch2NoiseSampling
	bit NOTE_VIBRATO_OVERRIDE, [hl]
	jr nz, .ch2VibratoOverride
	bit NOTE_FREQ_OVERRIDE, [hl]
	jr z, .ch2CheckEnvOverride
	ld a, [wCurTrackFrequency]
	ldh [rNR23], a
	ld a, [wCurTrackFrequency + 1]
	ldh [rNR24], a
.ch2CheckEnvOverride
	bit NOTE_ENV_OVERRIDE, [hl]
	jr z, .ch2CheckDutyOverride
	ld a, [wCurTrackVolumeEnvelope]
	ldh [rNR22], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR24], a
.ch2CheckDutyOverride
	bit NOTE_DUTY_OVERRIDE, [hl]
	ret z
	ld a, [wCurTrackDuty]
	ld d, a
	ldh a, [rNR21]
	and $3f
	or d
	ldh [rNR21], a
	ret

.ch2VibratoOverride
	ld a, [wCurTrackFrequency]
	ldh [rNR23], a
	ret

.ch2Rest
	ld a, $8
	ldh [rNR22], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR24], a
	ret

.ch2NoiseSampling
	ld hl, wCurTrackDuty
	ld a, $3f
	or [hl]
	ldh [rNR21], a
	ld a, [wCurTrackVolumeEnvelope]
	ldh [rNR22], a
	ld a, [wCurTrackFrequency]
	ldh [rNR23], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR24], a
	ret

UpdateChannels_Channel3_Bank10:
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	bit NOTE_REST, [hl]
	jr nz, .ch3Rest
	bit NOTE_NOISE_SAMPLING, [hl]
	jr nz, .ch3NoiseSampling
	bit NOTE_VIBRATO_OVERRIDE, [hl]
	jr nz, .ch3VibratoOverride
	bit NOTE_FREQ_OVERRIDE, [hl]
	jr z, .ch3CheckEnvOverride
	ld a, [wCurTrackFrequency]
	ldh [rNR33], a
	ld a, [wCurTrackFrequency + 1]
	ldh [rNR34], a
.ch3CheckEnvOverride
	bit NOTE_ENV_OVERRIDE, [hl]
	ret z
	xor a
	ldh [rNR30], a
	call LoadWavePattern_Bank10
	ld a, $80
	ldh [rNR30], a
	ld a, [wCurTrackFrequency]
	ldh [rNR33], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR34], a
	ret

.ch3VibratoOverride
	ld a, [wCurTrackFrequency]
	ldh [rNR33], a
	ret

.ch3Rest
	xor a
	ldh [rNR30], a
	ret

.ch3NoiseSampling
	ld a, $3f
	ldh [rNR31], a
	xor a
	ldh [rNR30], a
	call LoadWavePattern_Bank10
	ld a, $80
	ldh [rNR30], a
	ld a, [wCurTrackFrequency]
	ldh [rNR33], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR34], a
	ret

LoadWavePattern_Bank10:
	push hl
	ld a, [wCurTrackVolumeEnvelope]
	and $f
	ld l, a
	ld h, $0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, WavePatterns_Bank10
	add hl, de
	ld de, rWave_0
	push bc
	ld b, $10
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	pop bc
	pop hl
	ld a, [wCurTrackVolumeEnvelope]
	and $f0
	sla a
	ldh [rNR32], a  ; set volume of wave channel
	ret

UpdateChannels_Channel4_Bank10:
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	bit NOTE_REST, [hl]
	jr nz, .ch4Rest
	bit NOTE_NOISE_SAMPLING, [hl]
	jr nz, .ch4NoiseSampling
	bit NOTE_FREQ_OVERRIDE, [hl]
	jr z, .ch4CheckEnvOverride
	ld a, [wCurTrackFrequency]
	ldh [rNR43], a
.ch4CheckEnvOverride
	bit NOTE_ENV_OVERRIDE, [hl]
	ret z
	ld a, [wCurTrackVolumeEnvelope]
	ldh [rNR42], a
	ld a, $80
	ldh [rNR44], a
	ret

.ch4Rest
	ld a, $8
	ldh [rNR42], a
	ld a, $80
	ldh [rNR44], a
	ret

.ch4NoiseSampling
	ld a, $3f
	ldh [rNR41], a
	ld a, [wCurTrackVolumeEnvelope]
	ldh [rNR42], a
	ld a, [wCurTrackFrequency]
	ldh [rNR43], a
	ld a, $80
	ldh [rNR44], a
	ret

FadeMusic_Bank10:
	ld a, [wMusicFade]
	and a
	ret z
	ld a, [wMusicFadeCount]
	and a
	jr z, .update
	dec a
	ld [wMusicFadeCount], a
	ret

.update
	ld a, [wMusicFade]
	ld d, a
	and $7f
	ld [wMusicFadeCount], a
	ld a, [wVolume]
	and $7
	bit MUSIC_FADE_IN_F, d
	jr nz, .fadeIn
	and a
	jr z, .noVolume
	dec a
	jr .updateVolume

.noVolume
	ld a, [wMusicFadeID]
	ld e, a
	ld a, [wMusicFadeID + 1]
	ld d, a
	push bc
	call PlaySong_Bank10
	pop bc
	ld hl, wMusicFade
	set MUSIC_FADE_IN_F, [hl]
	ret

.fadeIn
	cp $7
	jr nc, .maxVolume
	inc a
	jr .updateVolume

.maxVolume
	xor a
	ld [wMusicFade], a
	ret

.updateVolume
	ld d, a
	swap a
	or d
	ld [wVolume], a
	ret

LoadNote_Bank10:
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	bit SOUND_PITCH_SLIDE, [hl]
	ret z
	ld hl, CHANNEL_NOTE_DURATION
	add hl, bc
	ld a, [hl]
	ld hl, wCurNoteDuration
	sub [hl]
	jr nc, .ok
	ld a, $1
.ok
	ld [hl], a
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_PITCH_SLIDE_TARGET
	add hl, bc
	ld a, e
	sub [hl]
	ld e, a
	ld a, d
	sbc $0
	ld d, a
	ld hl, CHANNEL_PITCH_SLIDE_TARGET + 1
	add hl, bc
	sub [hl]
	jr nc, .greaterThan
	ld hl, CHANNEL_FLAGS3
	add hl, bc
	set SOUND_PITCH_SLIDE_DIR, [hl]
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_PITCH_SLIDE_TARGET
	add hl, bc
	ld a, [hl]
	sub e
	ld e, a
	ld a, d
	sbc $0
	ld d, a
	ld hl, CHANNEL_PITCH_SLIDE_TARGET + 1
	add hl, bc
	ld a, [hl]
	sub d
	ld d, a
	jr .resume

.greaterThan
	ld hl, CHANNEL_FLAGS3
	add hl, bc
	res SOUND_PITCH_SLIDE_DIR, [hl]
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_PITCH_SLIDE_TARGET
	add hl, bc
	ld a, e
	sub [hl]
	ld e, a
	ld a, d
	sbc $0
	ld d, a
	ld hl, CHANNEL_PITCH_SLIDE_TARGET + 1
	add hl, bc
	sub [hl]
	ld d, a
.resume
	push bc
	ld hl, wCurNoteDuration
	ld b, $0
.loop
	inc b
	ld a, e
	sub [hl]
	ld e, a
	jr nc, .loop
	ld a, d
	and a
	jr z, .quit
	dec d
	jr .loop

.quit
	ld a, e
	add [hl]
	ld d, b
	pop bc
	ld hl, CHANNEL_PITCH_SLIDE_AMOUNT
	add hl, bc
	ld [hl], d
	ld hl, CHANNEL_PITCH_SLIDE_AMOUNT_FRACTION
	add hl, bc
	ld [hl], a
	ld hl, CHANNEL_FIELD23
	add hl, bc
	xor a
	ld [hl], a

	; fall through

GeneralHandler_Bank10:
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	bit SOUND_DUTY_LOOP, [hl]
	jr z, .pitchOffset
	ld hl, CHANNEL_DUTY_CYCLE_PATTERN
	add hl, bc
	ld a, [hl]
	rlca
	rlca
	ld [hl], a
	and $c0
	ld [wCurTrackDuty], a
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_DUTY_OVERRIDE, [hl]
.pitchOffset
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	bit SOUND_PITCH_OFFSET, [hl]
	jr z, .pitchSlide
	ld hl, CHANNEL_PITCH_OFFSET
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, wCurTrackFrequency
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	ld e, l
	ld d, h
	ld hl, wCurTrackFrequency
	ld [hl], e
	inc hl
	ld [hl], d
.pitchSlide
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	bit SOUND_PITCH_SLIDE, [hl]
	jp z, .vibrato
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_FLAGS3
	add hl, bc
	bit SOUND_PITCH_SLIDE_DIR, [hl]
	jr z, .decreasing
	ld hl, CHANNEL_PITCH_SLIDE_AMOUNT
	add hl, bc
	ld l, [hl]
	ld h, $0
	add hl, de
	ld d, h
	ld e, l
	ld hl, CHANNEL_PITCH_SLIDE_AMOUNT_FRACTION
	add hl, bc
	ld a, [hl]
	ld hl, CHANNEL_FIELD23
	add hl, bc
	add [hl]
	ld [hl], a
	ld a, $0
	adc e
	ld e, a
	ld a, $0
	adc d
	ld d, a
	ld hl, CHANNEL_PITCH_SLIDE_TARGET + 1
	add hl, bc
	ld a, [hl]
	cp d
	jp c, .finishedPitchSlide
	jr nz, .continuePitchSlide
	ld hl, CHANNEL_PITCH_SLIDE_TARGET
	add hl, bc
	ld a, [hl]
	cp e
	jp c, .finishedPitchSlide
	jr .continuePitchSlide

.decreasing
	ld a, e
	ld hl, CHANNEL_PITCH_SLIDE_AMOUNT
	add hl, bc
	ld e, [hl]
	sub e
	ld e, a
	ld a, d
	sbc $0
	ld d, a
	ld hl, CHANNEL_PITCH_SLIDE_AMOUNT_FRACTION
	add hl, bc
	ld a, [hl]
	add a
	ld [hl], a
	ld a, e
	sbc $0
	ld e, a
	ld a, d
	sbc $0
	ld d, a
	ld hl, CHANNEL_PITCH_SLIDE_TARGET + 1
	add hl, bc
	ld a, d
	cp [hl]
	jr c, .finishedPitchSlide
	jr nz, .continuePitchSlide
	ld hl, CHANNEL_PITCH_SLIDE_TARGET
	add hl, bc
	ld a, e
	cp [hl]
	jr nc, .continuePitchSlide
.finishedPitchSlide
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	res SOUND_PITCH_SLIDE, [hl]
	ld hl, CHANNEL_FLAGS3
	add hl, bc
	res SOUND_PITCH_SLIDE_DIR, [hl]
	; BUG: This should be CHANNEL_PITCH_SLIDE_TARGET. As written, e is loaded with the
	; target's high byte and d with CHANNEL_PITCH_SLIDE_AMOUNT, and that becomes the frequency.
	ld hl, CHANNEL_PITCH_SLIDE_TARGET + 1
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
.continuePitchSlide
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_FREQ_OVERRIDE, [hl]
.vibrato
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	bit SOUND_VIBRATO, [hl]
	jr z, .noteCutoff
	ld hl, CHANNEL_VIBRATO_DELAY_COUNT
	add hl, bc
	ld a, [hl]
	and a
	jr nz, .subExit
	ld hl, CHANNEL_VIBRATO_EXTENT
	add hl, bc
	ld a, [hl]
	and a
	jr z, .noteCutoff
	ld d, a
	ld hl, CHANNEL_VIBRATO_RATE
	add hl, bc
	ld a, [hl]
	and $f
	jr z, .toggle
.subExit
	dec [hl]
	jr .noteCutoff

.toggle
	ld a, [hl]
	swap [hl]
	or [hl]
	ld [hl], a
	ld a, [wCurTrackFrequency]
	ld e, a
	ld hl, CHANNEL_FLAGS3
	add hl, bc
	bit SOUND_VIBRATO_DIR, [hl]
	jr z, .down
	res SOUND_VIBRATO_DIR, [hl]
	ld a, d
	and $f
	ld d, a
	ld a, e
	sub d
	jr nc, .noCarry
	ld a, $0
	jr .noCarry

.down
	set SOUND_VIBRATO_DIR, [hl]
	ld a, d
	and $f0
	swap a
	add e
	jr nc, .noCarry
	ld a, $ff
.noCarry
	ld [wCurTrackFrequency], a
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_VIBRATO_OVERRIDE, [hl]
.noteCutoff
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	bit SOUND_UNKN_0B, [hl]
	ret z
	ld hl, CHANNEL_NOTE_CUTOFF_DELAY_COUNT
	add hl, bc
	ld a, [hl]
	and a
	jr z, .rest
	dec [hl]
	ret

.rest
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_REST, [hl]
	ret

HandleNoise_Bank10:
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_NOISE, [hl]
	ret z
	ld a, [wNoiseSampleDelay]
	and a
	jr z, .readSample
	dec a
	ld [wNoiseSampleDelay], a
	ret

.readSample
	ld hl, wNoiseSampleAddress
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [de]
	inc de
	cp $ff
	ret z
	and $f
	inc a
	ld [wNoiseSampleDelay], a
	ld a, [de]
	inc de
	ld [wCurTrackVolumeEnvelope], a
	ld a, [de]
	inc de
	ld [wCurTrackFrequency], a
	xor a
	ld [wCurTrackFrequency + 1], a
	ld hl, wNoiseSampleAddress
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_NOISE_SAMPLING, [hl]
	ret

ParseMusic_Bank10:
	call GetMusicByte_Bank10
	cp $ff
	jr z, .soundRet
	cp $d0
	jr c, .readNote
.readCommand
	call ParseMusicCommand_Bank10
	jr ParseMusic_Bank10

.readNote
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_SFX, [hl]
	jp nz, ParseSFXOrCry_Bank10
	bit SOUND_CRY, [hl]
	jp nz, ParseSFXOrCry_Bank10
	bit SOUND_NOISE, [hl]
	jp nz, GetNoiseSample_Bank10
	ld a, [wCurMusicByte]
	and $f
	call SetNoteDuration_Bank10
	ld a, [wCurMusicByte]
	swap a
	and $f
	jr z, .rest
	ld hl, CHANNEL_PITCH
	add hl, bc
	ld [hl], a
	ld e, a
	ld hl, CHANNEL_OCTAVE
	add hl, bc
	ld d, [hl]
	call GetFrequency_Bank10
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_NOISE_SAMPLING, [hl]
	jp LoadNote_Bank10

.rest
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_REST, [hl]
	ret

.soundRet
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_SUBROUTINE, [hl]
	jr nz, .readCommand
	ld a, [wCurChannel]
	cp $4
	jr nc, .chan5to8
	ld hl, CHANNEL_STRUCT_LENGTH * NUM_MUSIC_CHANS + CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_CHANNEL_ON, [hl]
	jr nz, .ok
.chan5to8
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_CRY, [hl]
	call nz, RestoreVolume_Bank10
	ld a, [wCurChannel]
	cp $4
	jr nz, .ok
	xor a
	ldh [rNR10], a
	ld [wPitchSweep], a
.ok
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	res SOUND_CHANNEL_ON, [hl]
	ld hl, CHANNEL_MUSIC_ID
	add hl, bc
	xor a
	ld [hli], a
	ld [hli], a
	ret

RestoreVolume_Bank10:
	ld a, [wCurChannel]
	cp $4
	ret nz
	xor a
	ld hl, wChannel6PitchOffset
	ld [hli], a
	ld [hl], a
	ld hl, wChannel8PitchOffset
	ld [hli], a
	ld [hl], a
	ld a, [wLastVolume]
	ld [wVolume], a
	xor a
	ld [wLastVolume], a
	ld [wSFXPriority], a
	ret

ParseSFXOrCry_Bank10:
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_NOISE_SAMPLING, [hl]
	ld a, [wCurMusicByte]
	call SetNoteDuration_Bank10
	call GetMusicByte_Bank10
	ld hl, CHANNEL_VOLUME_ENVELOPE
	add hl, bc
	ld [hl], a
	call GetMusicByte_Bank10
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld [hl], a
	ld a, [wCurChannel]
	and $3
	cp $3
	ret z
	call GetMusicByte_Bank10
	ld hl, CHANNEL_FREQUENCY + 1
	add hl, bc
	ld [hl], a
	ret

GetNoiseSample_Bank10:
	ld a, [wCurChannel]
	cp $3
	ret nz
	ld a, [wCurMusicByte]
	and $f
	call SetNoteDuration_Bank10
	ld a, [wSFXNoiseSampleSet]
	ld e, a
	ld d, $0
	ld hl, Drumkits_Bank10
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wCurMusicByte]
	swap a
	and $f
	ret z
	ld e, a
	ld d, $0
	add hl, de
	add hl, de
	ld a, [hli]
	ld [wNoiseSampleAddress], a
	ld a, [hl]
	ld [wNoiseSampleAddress + 1], a
	xor a
	ld [wNoiseSampleDelay], a
	ret

ParseMusicCommand_Bank10:
	ld a, [wCurMusicByte]
	sub $d0
	ld e, a
	ld d, $0
	ld hl, MusicCommands_Bank10
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

MusicCommands_Bank10:
	dw Music_Octave_Bank10
	dw Music_Octave_Bank10
	dw Music_Octave_Bank10
	dw Music_Octave_Bank10
	dw Music_Octave_Bank10
	dw Music_Octave_Bank10
	dw Music_Octave_Bank10
	dw Music_Octave_Bank10
	dw Music_NoteType_Bank10
	dw Music_Transpose_Bank10
	dw Music_Tempo_Bank10
	dw Music_DutyCycle_Bank10
	dw Music_VolumeEnvelope_Bank10
	dw Music_PitchSweep_Bank10
	dw Music_DutyCyclePattern_Bank10
	dw Music_ToggleSFX_Bank10
	dw Music_PitchSlide_Bank10
	dw Music_Vibrato_Bank10
	dw MusicE2_Bank10
	dw Music_ToggleNoise_Bank10
	dw Music_ForceStereoPanning_Bank10
	dw Music_Volume_Bank10
	dw Music_PitchOffset_Bank10
	dw MusicE7_Bank10
	dw MusicE8_Bank10
	dw Music_TempoRelative_Bank10
	dw MusicEA_Bank10
	dw MusicEB_Bank10
	dw Music_SFXPriorityOn_Bank10
	dw Music_SFXPriorityOff_Bank10
	dw MusicEE_Bank10
	dw MusicEF_Bank10
	dw MusicF0_Bank10
	dw MusicF1_Bank10
	dw MusicF2_Bank10
	dw MusicF3_Bank10
	dw MusicF4_Bank10
	dw MusicF5_Bank10
	dw MusicF6_Bank10
	dw MusicF7_Bank10
	dw MusicF8_Bank10
	dw MusicF9_Bank10
	dw Music_SetCondition_Bank10
	dw Music_JumpIf_Bank10
	dw Music_Jump_Bank10
	dw Music_Loop_Bank10
	dw Music_Call_Bank10
	dw Music_Ret_Bank10

MusicE7_Bank10:
MusicE8_Bank10:
MusicEA_Bank10:
MusicEB_Bank10:
MusicEE_Bank10:
MusicEF_Bank10:
MusicF0_Bank10:
MusicF1_Bank10:
MusicF2_Bank10:
MusicF3_Bank10:
MusicF4_Bank10:
MusicF5_Bank10:
MusicF6_Bank10:
MusicF7_Bank10:
MusicF8_Bank10:
MusicF9_Bank10:
; unimplemented commands
	ret

Music_Ret_Bank10:
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	res SOUND_SUBROUTINE, [hl]
	ld hl, CHANNEL_LAST_MUSIC_ADDRESS
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ret

Music_Call_Bank10:
	call GetMusicByte_Bank10
	ld e, a
	call GetMusicByte_Bank10
	ld d, a
	push de
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_LAST_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	pop de
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	set SOUND_SUBROUTINE, [hl]
	ret

Music_Jump_Bank10:
	call GetMusicByte_Bank10
	ld e, a
	call GetMusicByte_Bank10
	ld d, a
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ret

Music_Loop_Bank10:
	call GetMusicByte_Bank10
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_LOOPING, [hl]
	jr nz, .checkLoop
	and a
	jr z, .loop
	dec a
	set SOUND_LOOPING, [hl]
	ld hl, CHANNEL_LOOP_COUNT
	add hl, bc
	ld [hl], a
.checkLoop
	ld hl, CHANNEL_LOOP_COUNT
	add hl, bc
	ld a, [hl]
	and a
	jr z, .endLoop
	dec [hl]
.loop
	call GetMusicByte_Bank10
	ld e, a
	call GetMusicByte_Bank10
	ld d, a
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ret

.endLoop
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	res SOUND_LOOPING, [hl]
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc de
	inc de
	ld [hl], d
	dec hl
	ld [hl], e
	ret

Music_SetCondition_Bank10:
	call GetMusicByte_Bank10
	ld hl, CHANNEL_CONDITION
	add hl, bc
	ld [hl], a
	ret

Music_JumpIf_Bank10:
	call GetMusicByte_Bank10
	ld hl, CHANNEL_CONDITION
	add hl, bc
	cp [hl]
	jr z, .jump
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	inc de
	inc de
	ld [hl], d
	dec hl
	ld [hl], e
	ret

.jump
	call GetMusicByte_Bank10
	ld e, a
	call GetMusicByte_Bank10
	ld d, a
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ret

MusicE2_Bank10:
	call GetMusicByte_Bank10
	ld hl, CHANNEL_NOTE_CUTOFF_DELAY
	add hl, bc
	ld [hl], a
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_UNKN_0B, [hl]
	ret

Music_Vibrato_Bank10:
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_VIBRATO, [hl]
	ld hl, CHANNEL_FLAGS3
	add hl, bc
	res SOUND_VIBRATO_DIR, [hl]
	call GetMusicByte_Bank10
	ld hl, CHANNEL_VIBRATO_DELAY
	add hl, bc
	ld [hl], a
	ld hl, CHANNEL_VIBRATO_DELAY_COUNT
	add hl, bc
	ld [hl], a
	call GetMusicByte_Bank10
	ld hl, CHANNEL_VIBRATO_EXTENT
	add hl, bc
	ld d, a
	and $f0
	swap a
	srl a
	ld e, a
	adc $0
	swap a
	or e
	ld [hl], a
	ld hl, CHANNEL_VIBRATO_RATE
	add hl, bc
	ld a, d
	and $f
	ld d, a
	swap a
	or d
	ld [hl], a
	ret

Music_PitchSlide_Bank10:
	call GetMusicByte_Bank10
	ld [wCurNoteDuration], a
	call GetMusicByte_Bank10
	ld d, a
	and $f
	ld e, a
	ld a, d
	swap a
	and $f
	ld d, a
	call GetFrequency_Bank10
	ld hl, CHANNEL_PITCH_SLIDE_TARGET
	add hl, bc
	ld [hl], e
	ld hl, CHANNEL_PITCH_SLIDE_TARGET + 1
	add hl, bc
	ld [hl], d
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_PITCH_SLIDE, [hl]
	ret

Music_PitchOffset_Bank10:
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_PITCH_OFFSET, [hl]
	ld hl, CHANNEL_PITCH_OFFSET + 1
	add hl, bc
	call GetMusicByte_Bank10
	ld [hld], a
	call GetMusicByte_Bank10
	ld [hl], a
	ret

Music_DutyCyclePattern_Bank10:
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_DUTY_LOOP, [hl]
	call GetMusicByte_Bank10
	rrca
	rrca
	ld hl, CHANNEL_DUTY_CYCLE_PATTERN
	add hl, bc
	ld [hl], a
	and $c0
	ld hl, CHANNEL_DUTY_CYCLE
	add hl, bc
	ld [hl], a
	ret

Music_ToggleSFX_Bank10:
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_SFX, [hl]
	jr z, .on
	res SOUND_SFX, [hl]
	ret

.on
	set SOUND_SFX, [hl]
	ret

Music_ToggleNoise_Bank10:
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_NOISE, [hl]
	jr z, .on
	res SOUND_NOISE, [hl]
	ret

.on
	set SOUND_NOISE, [hl]
	call GetMusicByte_Bank10
	ld [wSFXNoiseSampleSet], a
	ret

Music_NoteType_Bank10:
	call GetMusicByte_Bank10
	ld hl, CHANNEL_NOTE_LENGTH
	add hl, bc
	ld [hl], a
	ld a, [wCurChannel]
	and $3
	cp $3
	ret z
	call Music_VolumeEnvelope_Bank10
	ret

Music_PitchSweep_Bank10:
	call GetMusicByte_Bank10
	ld [wPitchSweep], a
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_PITCH_SWEEP, [hl]
	ret

Music_DutyCycle_Bank10:
	call GetMusicByte_Bank10
	rrca
	rrca
	and $c0
	ld hl, CHANNEL_DUTY_CYCLE
	add hl, bc
	ld [hl], a
	ret

Music_VolumeEnvelope_Bank10:
	call GetMusicByte_Bank10
	ld hl, CHANNEL_VOLUME_ENVELOPE
	add hl, bc
	ld [hl], a
	ret

Music_Tempo_Bank10:
	call GetMusicByte_Bank10
	ld d, a
	call GetMusicByte_Bank10
	ld e, a
	call SetGlobalTempo_Bank10
	ret

Music_Octave_Bank10:
	ld hl, CHANNEL_OCTAVE
	add hl, bc
	ld a, [wCurMusicByte]
	and $7
	ld [hl], a
	ret

Music_Transpose_Bank10:
	call GetMusicByte_Bank10
	ld hl, CHANNEL_TRANSPOSITION
	add hl, bc
	ld [hl], a
	ret

Music_ForceStereoPanning_Bank10:
	ld a, [wCurChannel]
	call SetLRTracks_Bank10
	call GetMusicByte_Bank10
	ld hl, CHANNEL_TRACKS
	add hl, bc
	and [hl]
	ld [hl], a
	ret

Music_Volume_Bank10:
	call GetMusicByte_Bank10
	ld a, [wMusicFade]
	and a
	ret nz
	ld a, [wCurMusicByte]
	ld [wVolume], a
	ret

Music_TempoRelative_Bank10:
	call GetMusicByte_Bank10
	; cast to s16
	ld e, a
	cp $80
	jr nc, .negative
	ld d, $0
	jr .ok

.negative
	ld d, $ff
.ok
	ld hl, CHANNEL_TEMPO
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
	ld e, l
	ld d, h
	call SetGlobalTempo_Bank10
	ret

Music_SFXPriorityOn_Bank10:
	ld a, $1
	ld [wSFXPriority], a
	ret

Music_SFXPriorityOff_Bank10:
	xor a
	ld [wSFXPriority], a
	ret

GetMusicByte_Bank10:
	push hl
	push de
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld a, [de]
	ld [wCurMusicByte], a
	inc de
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	pop de
	pop hl
	ld a, [wCurMusicByte]
	ret

GetFrequency_Bank10:
	ld hl, CHANNEL_TRANSPOSITION
	add hl, bc
	ld a, [hl]
	swap a
	and $f
	add d
	push af
	ld hl, CHANNEL_TRANSPOSITION
	add hl, bc
	ld a, [hl]
	and $f
	ld l, a
	ld d, $0
	ld h, d
	add hl, de
	add hl, hl
	ld de, FrequencyTable_Bank10
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	pop af
.loop
	cp $7
	jr nc, .ok
	sra d
	rr e
	inc a
	jr .loop

.ok
	ld a, d
	and $7
	ld d, a
	ret

SetNoteDuration_Bank10:
	inc a
	ld e, a
	ld d, $0
	ld hl, CHANNEL_NOTE_LENGTH
	add hl, bc
	ld a, [hl]
	ld l, $0
	call SetNoteDuration_Multiply_Bank10
	ld a, l
	ld hl, CHANNEL_TEMPO
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_NOTE_DURATION_MODIFIER
	add hl, bc
	ld l, [hl]
	call SetNoteDuration_Multiply_Bank10
	ld e, l
	ld d, h
	ld hl, CHANNEL_NOTE_DURATION_MODIFIER
	add hl, bc
	ld [hl], e
	ld hl, CHANNEL_NOTE_DURATION
	add hl, bc
	ld [hl], d
	ret

SetNoteDuration_Multiply_Bank10:
	ld h, $0
.loop
	srl a
	jr nc, .skip
	add hl, de
.skip
	sla e
	rl d
	and a
	jr nz, .loop
	ret

SetGlobalTempo_Bank10:
	push bc
	ld a, [wCurChannel]
	cp $4
	jr nc, .sfxChannels
	ld bc, wChannel1
	call Tempo_Bank10
	ld bc, wChannel2
	call Tempo_Bank10
	ld bc, wChannel3
	call Tempo_Bank10
	ld bc, wChannel4
	call Tempo_Bank10
	jr .end

.sfxChannels
	ld bc, wChannel5
	call Tempo_Bank10
	ld bc, wChannel6
	call Tempo_Bank10
	ld bc, wChannel7
	call Tempo_Bank10
	ld bc, wChannel8
	call Tempo_Bank10
.end
	pop bc
	ret

Tempo_Bank10:
	ld hl, CHANNEL_TEMPO
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	xor a
	ld hl, CHANNEL_NOTE_DURATION_MODIFIER
	add hl, bc
	ld [hl], a
	ret

StartChannel_Bank10:
	call ResetPitchSweep_Bank10
	ld a, [wCurLoadingChannel]
	jr .gotChannel

	ld a, [wCurChannel]
.gotChannel
	call SetLRTracks_Bank10
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	set SOUND_CHANNEL_ON, [hl]
	ret

SetLRTracks_Bank10:
	push de
	and $3
	ld e, a
	ld d, $0
	ld hl, MonoTracks_Bank10
	add hl, de
	ld a, [hl]
	ld hl, CHANNEL_TRACKS
	add hl, bc
	ld [hl], a
	pop de
	ret

ResetPitchSweep_Bank10:
; Clears the pitch sweep when the channel being loaded is a pulse 1 channel (channel 1 or 5).
	ld a, [wCurLoadingChannel]
	and $3
	cp $0
	ret nz
	xor a
	ldh [rNR10], a
	ld [wPitchSweep], a
	ret

MusicOn_Bank10:
	ld a, $1
	ld [wMusicPlaying], a
	ret

MusicOff_Bank10:
	xor a
	ld [wMusicPlaying], a
	ret

FrequencyTable_Bank10:
	dw $0000
	dw $f82c
	dw $f89d
	dw $f907
	dw $f96b
	dw $f9ca
	dw $fa23
	dw $fa77
	dw $fac7
	dw $fb12
	dw $fb58
	dw $fb9b
	dw $fbda
	dw $fc16
	dw $fc4e
	dw $fc83
	dw $fcb5
	dw $fce5
	dw $fd11
	dw $fd3b
	dw $fd63
	dw $fd89
	dw $fdac
	dw $fdcd
	dw $fded

WavePatterns_Bank10:
INCLUDE "audio/wave_samples.asm"

Drumkits_Bank10:
INCLUDE "audio/drumkits.asm"

MonoTracks_Bank10:
	db $11, $22, $44, $88

ChannelPointers_Bank10:
	dw wChannel1
	dw wChannel2
	dw wChannel3
	dw wChannel4
	dw wChannel5
	dw wChannel6
	dw wChannel7
	dw wChannel8

SongHeaderPointers_Bank10:
	dw Music_Nothing10
	dw Music_BlueField
	dw Music_CatchEmBlue
	dw Music_HurryUpBlue
	dw Music_HiScore
	dw Music_GameOver

INCLUDE "audio/music/nothing10.asm"
INCLUDE "audio/music/bluefield.asm"
INCLUDE "audio/music/catchemblue.asm"
INCLUDE "audio/music/hiscore.asm"
INCLUDE "audio/music/gameover.asm"
INCLUDE "audio/music/hurryupblue.asm"

SoundEffects_Bank10:
	dw Sfx_SoundEffect0_Bank10
	dw Sfx_SoundEffect1_Bank10
	dw Sfx_SoundEffect2_Bank10
	dw Sfx_SoundEffect3_Bank10
	dw Sfx_SoundEffect4_Bank10
	dw Sfx_SoundEffect5_Bank10
	dw Sfx_SoundEffect6_Bank10
	dw Sfx_SoundEffect7_Bank10
	dw Sfx_SoundEffect8_Bank10
	dw Sfx_SoundEffect9_Bank10
	dw Sfx_SoundEffect10_Bank10
	dw Sfx_SoundEffect11_Bank10
	dw Sfx_SoundEffect12_Bank10
	dw Sfx_SoundEffect13_Bank10
	dw Sfx_SoundEffect14_Bank10
	dw Sfx_SoundEffect15_Bank10
	dw Sfx_SoundEffect16_Bank10
	dw Sfx_SoundEffect17_Bank10
	dw Sfx_SoundEffect18_Bank10
	dw Sfx_SoundEffect19_Bank10
	dw Sfx_SoundEffect20_Bank10
	dw Sfx_SoundEffect21_Bank10
	dw Sfx_SoundEffect22_Bank10
	dw Sfx_SoundEffect23_Bank10
	dw Sfx_SoundEffect24_Bank10
	dw Sfx_SoundEffect25_Bank10
	dw Sfx_SoundEffect26_Bank10
	dw Sfx_SoundEffect27_Bank10
	dw Sfx_SoundEffect28_Bank10
	dw Sfx_SoundEffect29_Bank10
	dw Sfx_SoundEffect30_Bank10
	dw Sfx_SoundEffect31_Bank10
	dw Sfx_SoundEffect32_Bank10
	dw Sfx_SoundEffect33_Bank10
	dw Sfx_SoundEffect34_Bank10
	dw Sfx_SoundEffect35_Bank10
	dw Sfx_SoundEffect36_Bank10
	dw Sfx_SoundEffect37_Bank10
	dw Sfx_SoundEffect38_Bank10
	dw Sfx_SoundEffect39_Bank10
	dw Sfx_SoundEffect40_Bank10
	dw Sfx_SoundEffect41_Bank10
	dw Sfx_SoundEffect42_Bank10
	dw Sfx_SoundEffect43_Bank10
	dw Sfx_SoundEffect44_Bank10
	dw Sfx_SoundEffect45_Bank10
	dw Sfx_SoundEffect46_Bank10
	dw Sfx_SoundEffect47_Bank10
	dw Sfx_SoundEffect48_Bank10
	dw Sfx_SoundEffect49_Bank10
	dw Sfx_SoundEffect50_Bank10
	dw Sfx_SoundEffect51_Bank10
	dw Sfx_SoundEffect52_Bank10
	dw Sfx_SoundEffect53_Bank10
	dw Sfx_SoundEffect54_Bank10
	dw Sfx_SoundEffect55_Bank10
	dw Sfx_SoundEffect56_Bank10
	dw Sfx_SoundEffect57_Bank10
	dw Sfx_SoundEffect58_Bank10
	dw Sfx_SoundEffect59_Bank10
	dw Sfx_SoundEffect60_Bank10
	dw Sfx_SoundEffect61_Bank10
	dw Sfx_SoundEffect62_Bank10
	dw Sfx_SoundEffect63_Bank10
	dw Sfx_SoundEffect64_Bank10
	dw Sfx_SoundEffect65_Bank10
	dw Sfx_SoundEffect66_Bank10
	dw Sfx_SoundEffect67_Bank10
	dw Sfx_SoundEffect68_Bank10
	dw Sfx_SoundEffect69_Bank10
	dw Sfx_SoundEffect70_Bank10
	dw Sfx_SoundEffect71_Bank10
	dw Sfx_SoundEffect72_Bank10
	dw Sfx_SoundEffect73_Bank10
	dw Sfx_SoundEffect74_Bank10
	dw Sfx_SoundEffect75_Bank10
	dw Sfx_SoundEffect76_Bank10
	dw Sfx_SoundEffect77_Bank10

INCLUDE "audio/sfx_10.asm"

CryBasePointers_Bank10:
	dw Cry_00_Bank10
	dw Cry_01_Bank10
	dw Cry_02_Bank10
	dw Cry_03_Bank10
	dw Cry_04_Bank10
	dw Cry_05_Bank10
	dw Cry_06_Bank10
	dw Cry_07_Bank10
	dw Cry_08_Bank10
	dw Cry_09_Bank10
	dw Cry_0A_Bank10
	dw Cry_0B_Bank10
	dw Cry_0C_Bank10
	dw Cry_0D_Bank10
	dw Cry_0E_Bank10
	dw Cry_0F_Bank10
	dw Cry_10_Bank10
	dw Cry_11_Bank10
	dw Cry_12_Bank10
	dw Cry_13_Bank10
	dw Cry_14_Bank10
	dw Cry_15_Bank10
	dw Cry_16_Bank10
	dw Cry_17_Bank10
	dw Cry_18_Bank10
	dw Cry_19_Bank10
	dw Cry_1A_Bank10
	dw Cry_1B_Bank10
	dw Cry_1C_Bank10
	dw Cry_1D_Bank10
	dw Cry_1E_Bank10
	dw Cry_1F_Bank10
	dw Cry_20_Bank10
	dw Cry_21_Bank10
	dw Cry_22_Bank10
	dw Cry_23_Bank10
	dw Cry_24_Bank10
	dw Cry_25_Bank10

CryData_Bank10:
; Each entry is in the following format:
; [base cry id], [pitch], [length
	dw $000F, $0080, $0081  ; BULBASAUR
	dw $000F, $0020, $0100  ; IVYSAUR
	dw $000F, $0000, $0140  ; VENUSAUR
	dw $0004, $0060, $00C0  ; CHARMANDER
	dw $0004, $0020, $00C0  ; CHARMELEON
	dw $0004, $0000, $0100  ; CHARIZARD
	dw $001D, $0060, $00C0  ; SQUIRTLE
	dw $001D, $0020, $00C0  ; WARTORTLE
	dw $0013, $0000, $0100  ; BLASTOISE
	dw $0016, $0080, $00A0  ; CATERPIE
	dw $001C, $00CC, $0081  ; METAPOD
	dw $0016, $0077, $00C0  ; BUTTERFREE
	dw $0015, $00EE, $0081  ; WEEDLE
	dw $0013, $00FF, $0081  ; KAKUNA
	dw $0013, $0060, $0100  ; BEEDRILL
	dw $000E, $00DF, $0084  ; PIDGEY
	dw $0014, $0028, $0140  ; PIDGEOTTO
	dw $0014, $0011, $017F  ; PIDGEOT
	dw $0022, $0000, $0100  ; RATTATA
	dw $0022, $0020, $017F  ; RATICATE
	dw $0010, $0000, $0100  ; SPEAROW
	dw $0018, $0040, $0120  ; FEAROW
	dw $0017, $0012, $00C0  ; EKANS
	dw $0017, $00E0, $0090  ; ARBOK
	dw $000F, $00EE, $0081  ; PIKACHU
	dw $0009, $00EE, $0088  ; RAICHU
	dw $0000, $0020, $00C0  ; SANDSHREW
	dw $0000, $00FF, $017F  ; SANDSLASH
	dw $0001, $0000, $0100  ; NIDORAN_F
	dw $0001, $002C, $0160  ; NIDORINA
	dw $000A, $0000, $0100  ; NIDOQUEEN
	dw $0000, $0000, $0100  ; NIDORAN_M
	dw $0000, $002C, $0140  ; NIDORINO
	dw $0009, $0000, $0100  ; NIDOKING
	dw $0019, $00CC, $0081  ; CLEFAIRY
	dw $0019, $00AA, $00A0  ; CLEFABLE
	dw $0024, $004F, $0090  ; VULPIX
	dw $0024, $0088, $00E0  ; NINETALES
	dw $000E, $00FF, $00B5  ; JIGGLYPUFF
	dw $000E, $0068, $00E0  ; WIGGLYTUFF
	dw $001D, $00E0, $0100  ; ZUBAT
	dw $001D, $00FA, $0100  ; GOLBAT
	dw $0008, $00DD, $0081  ; ODDISH
	dw $0008, $00AA, $00C0  ; GLOOM
	dw $0023, $0022, $017F  ; VILEPLUME
	dw $001E, $0020, $0160  ; PARAS
	dw $001E, $0042, $017F  ; PARASECT
	dw $001A, $0044, $00C0  ; VENONAT
	dw $001A, $0029, $0100  ; VENOMOTH
	dw $000B, $00AA, $0081  ; DIGLETT
	dw $000B, $002A, $0090  ; DUGTRIO
	dw $0019, $0077, $0090  ; MEOWTH
	dw $0019, $0099, $017F  ; PERSIAN
	dw $0021, $0020, $00E0  ; PSYDUCK
	dw $0021, $00FF, $00C0  ; GOLDUCK
	dw $000A, $00DD, $00E0  ; MANKEY
	dw $000A, $00AF, $00C0  ; PRIMEAPE
	dw $001F, $0020, $00C0  ; GROWLITHE
	dw $0015, $0000, $0100  ; ARCANINE
	dw $000E, $00FF, $017F  ; POLIWAG
	dw $000E, $0077, $00E0  ; POLIWHIRL
	dw $000E, $0000, $017F  ; POLIWRATH
	dw $001C, $00C0, $0081  ; ABRA
	dw $001C, $00A8, $0140  ; KADABRA
	dw $001C, $0098, $017F  ; ALAKAZAM
	dw $001F, $00EE, $0081  ; MACHOP
	dw $001F, $0048, $00E0  ; MACHOKE
	dw $001F, $0008, $0140  ; MACHAMP
	dw $0021, $0055, $0081  ; BELLSPROUT
	dw $0025, $0044, $00A0  ; WEEPINBELL
	dw $0025, $0066, $014C  ; VICTREEBEL
	dw $001A, $0000, $0100  ; TENTACOOL
	dw $001A, $00EE, $017F  ; TENTACRUEL
	dw $0024, $00F0, $0090  ; GEODUDE
	dw $0024, $0000, $0100  ; GRAVELER
	dw $0012, $00E0, $00C0  ; GOLEM
	dw $0025, $0000, $0100  ; PONYTA
	dw $0025, $0020, $0140  ; RAPIDASH
	dw $0002, $0000, $0100  ; SLOWPOKE
	dw $001F, $0000, $0100  ; SLOWBRO
	dw $001C, $0080, $00E0  ; MAGNEMITE
	dw $001C, $0020, $0140  ; MAGNETON
	dw $0010, $00DD, $0081  ; FARFETCH_D
	dw $000B, $00BB, $0081  ; DODUO
	dw $000B, $0099, $00A0  ; DODRIO
	dw $000C, $0088, $0140  ; SEEL
	dw $000C, $0023, $017F  ; DEWGONG
	dw $0005, $0000, $0100  ; GRIMER
	dw $0007, $00EF, $017F  ; MUK
	dw $0018, $0000, $0100  ; SHELLDER
	dw $0018, $006F, $0160  ; CLOYSTER
	dw $001C, $0000, $0100  ; GASTLY
	dw $001C, $0030, $00C0  ; HAUNTER
	dw $0007, $0000, $017F  ; GENGAR
	dw $0017, $00FF, $0140  ; ONIX
	dw $000D, $0088, $00A0  ; DROWZEE
	dw $000D, $00EE, $00C0  ; HYPNO
	dw $0020, $0020, $0160  ; KRABBY
	dw $0020, $00EE, $0160  ; KINGLER
	dw $0006, $00ED, $0100  ; VOLTORB
	dw $0006, $00A8, $0110  ; ELECTRODE
	dw $000B, $0000, $0100  ; EXEGGCUTE
	dw $000D, $0000, $0100  ; EXEGGUTOR
	dw $0019, $0000, $0100  ; CUBONE
	dw $0008, $004F, $00E0  ; MAROWAK
	dw $0012, $0080, $0140  ; HITMONLEE
	dw $000C, $00EE, $0140  ; HITMONCHAN
	dw $000C, $0000, $0100  ; LICKITUNG
	dw $0012, $00E6, $015D  ; KOFFING
	dw $0012, $00FF, $017F  ; WEEZING
	dw $0004, $0000, $0100  ; RHYHORN
	dw $0011, $0000, $0100  ; RHYDON
	dw $0014, $000A, $0140  ; CHANSEY
	dw $0012, $0000, $0100  ; TANGELA
	dw $0003, $0000, $0100  ; KANGASKHAN
	dw $0019, $0099, $0090  ; HORSEA
	dw $0019, $003C, $0081  ; SEADRA
	dw $0016, $0080, $00C0  ; GOLDEEN
	dw $0016, $0010, $017F  ; SEAKING
	dw $001E, $0002, $00A0  ; STARYU
	dw $001E, $0000, $0100  ; STARMIE
	dw $0020, $0008, $00C0  ; MR_MIME
	dw $0016, $0000, $0100  ; SCYTHER
	dw $000D, $00FF, $017F  ; JYNX
	dw $0006, $008F, $017F  ; ELECTABUZZ
	dw $0004, $00FF, $00B0  ; MAGMAR
	dw $0014, $0000, $0100  ; PINSIR
	dw $001D, $0011, $00C0  ; TAUROS
	dw $0017, $0080, $0080  ; MAGIKARP
	dw $0017, $0000, $0100  ; GYARADOS
	dw $001B, $0000, $0100  ; LAPRAS
	dw $000E, $00FF, $017F  ; DITTO
	dw $001A, $0088, $00E0  ; EEVEE
	dw $001A, $00AA, $017F  ; VAPOREON
	dw $001A, $003D, $0100  ; JOLTEON
	dw $001A, $0010, $00A0  ; FLAREON
	dw $0025, $00AA, $017F  ; PORYGON
	dw $001F, $00F0, $0081  ; OMANYTE
	dw $001F, $00FF, $00C0  ; OMASTAR
	dw $0016, $00BB, $00C0  ; KABUTO
	dw $0018, $00EE, $0081  ; KABUTOPS
	dw $0023, $0020, $0170  ; AERODACTYL
	dw $0005, $0055, $0081  ; SNORLAX
	dw $0009, $0080, $00C0  ; ARTICUNO
	dw $0018, $00FF, $0100  ; ZAPDOS
	dw $0009, $00F8, $00C0  ; MOLTRES
	dw $000F, $0060, $00C0  ; DRATINI
	dw $000F, $0040, $0100  ; DRAGONAIR
	dw $000F, $003C, $0140  ; DRAGONITE
	dw $001E, $0099, $017F  ; MEWTWO
	dw $001E, $00EE, $017F  ; MEW

INCLUDE "audio/cries_10.asm"
