InitSound_BankF: ; 0x3c000
	push hl
	push de
	push bc
	push af
	call MusicOff_BankF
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
	call MusicOn_BankF
	pop af
	pop bc
	pop de
	pop hl
	ret

LoadChannel_BankF: ; 0x3c042
	ld a, [de]
	inc de
	and $7
	ld [wCurLoadingChannel], a
	ld c, a
	ld b, $0
	ld hl, ChannelPointers_BankF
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

; 3c08b
; Junk bytes that pad PlaySong to a $10-aligned address.
	ld hl, $c405
	ld a, $09

PlaySong_BankF: ; 0x3c090
	push de
	call InitSound_BankF
	pop de
	call MusicOff_BankF
	ld hl, wMusicID
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, SongHeaderPointers_BankF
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
	call LoadChannel_BankF
	call StartChannel_BankF
	pop af
	dec a
	jr nz, .loop
	call MusicOn_BankF
	ret

; 3c0bb
; Junk bytes that pad PlaySoundEffect to a $10-aligned address.
	ld bc, $cd55
	ld [hl], c
	ld d, h

PlaySoundEffect_BankF: ; 0x3c0c0
	call MusicOff_BankF
	ld hl, wMusicID
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, SoundEffects_BankF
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
	call LoadChannel_BankF
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	set SOUND_SFX, [hl]
	call StartChannel_BankF
	pop af
	dec a
	jr nz, .loop
	call MusicOn_BankF
	ret

; 0x3c0ec
; Junk bytes that pad PlayCry to a $10-aligned address.
	db $C3, $57, $41, $CD

PlayCry_BankF: ; 0x3c0f0
; Plays a Pokemon cry.
; Input: e = mon id
	call MusicOff_BankF
	ld a, e
	and a
	ret z
	dec e
	ld d, $0
	ld hl, CryData_BankF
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
	ld hl, CryBasePointers_BankF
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
	call LoadChannel_BankF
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
	call StartChannel_BankF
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
	call MusicOn_BankF
	ret

; 0x3c17c
; Junk bytes that pad UpdateSound to a $10-aligned address.
	db $CD, $2E, $45, $CA

UpdateSound_BankF: ; 0x3c180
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
	call ParseMusic_BankF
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
	call GeneralHandler_BankF
	call HandleNoise_BankF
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
	call UpdateChannels_BankF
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
	call FadeMusic_BankF
	ld a, [wVolume]
	ldh [rNR50], a
	ld a, [wSoundOutput]
	ldh [rNR51], a
	ret

UpdateChannels_BankF: ; 0x3c24d
	ld hl, UpdateChannels_ChannelFunctions_BankF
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

UpdateChannels_ChannelFunctions_BankF: ; 0x3c25e
	dw UpdateChannels_Channel1_BankF
	dw UpdateChannels_Channel2_BankF
	dw UpdateChannels_Channel3_BankF
	dw UpdateChannels_Channel4_BankF
	dw UpdateChannels_Channel1_BankF
	dw UpdateChannels_Channel2_BankF
	dw UpdateChannels_Channel3_BankF
	dw UpdateChannels_Channel4_BankF

UpdateChannels_Channel1_BankF: ; 0x3c26e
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

UpdateChannels_Channel2_BankF: ; 0x3c2e0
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

UpdateChannels_Channel3_BankF: ; 0x3c349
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
	call LoadWavePattern_BankF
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
	call LoadWavePattern_BankF
	ld a, $80
	ldh [rNR30], a
	ld a, [wCurTrackFrequency]
	ldh [rNR33], a
	ld a, [wCurTrackFrequency + 1]
	or $80
	ldh [rNR34], a
	ret

LoadWavePattern_BankF: ; 0x3c3a6
	push hl
	ld a, [wCurTrackVolumeEnvelope]
	and $f
	ld l, a
	ld h, $0
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, WavePatterns_BankF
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

UpdateChannels_Channel4_BankF: ; 0x3c3cf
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

FadeMusic_BankF: ; 0x3c40d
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
	call PlaySong_BankF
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

LoadNote_BankF: ; 0x3c45c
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

GeneralHandler_BankF: ; 0x3c4f0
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

HandleNoise_BankF: ; 0x3c632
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

ParseMusic_BankF: ; 0x3c670
	call GetMusicByte_BankF
	cp $ff
	jr z, .soundRet
	cp $d0
	jr c, .readNote
.readCommand
	call ParseMusicCommand_BankF
	jr ParseMusic_BankF

.readNote
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_SFX, [hl]
	jp nz, ParseSFXOrCry_BankF
	bit SOUND_CRY, [hl]
	jp nz, ParseSFXOrCry_BankF
	bit SOUND_NOISE, [hl]
	jp nz, GetNoiseSample_BankF
	ld a, [wCurMusicByte]
	and $f
	call SetNoteDuration_BankF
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
	call GetFrequency_BankF
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_NOISE_SAMPLING, [hl]
	jp LoadNote_BankF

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
	call nz, RestoreVolume_BankF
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

RestoreVolume_BankF: ; 0x3c704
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

ParseSFXOrCry_BankF: ; 0x3c723
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_NOISE_SAMPLING, [hl]
	ld a, [wCurMusicByte]
	call SetNoteDuration_BankF
	call GetMusicByte_BankF
	ld hl, CHANNEL_VOLUME_ENVELOPE
	add hl, bc
	ld [hl], a
	call GetMusicByte_BankF
	ld hl, CHANNEL_FREQUENCY
	add hl, bc
	ld [hl], a
	ld a, [wCurChannel]
	and $3
	cp $3
	ret z
	call GetMusicByte_BankF
	ld hl, CHANNEL_FREQUENCY + 1
	add hl, bc
	ld [hl], a
	ret

GetNoiseSample_BankF: ; 0x3c750
	ld a, [wCurChannel]
	cp $3
	ret nz
	ld a, [wCurMusicByte]
	and $f
	call SetNoteDuration_BankF
	ld a, [wSFXNoiseSampleSet]
	ld e, a
	ld d, $0
	ld hl, Drumkits_BankF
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

ParseMusicCommand_BankF: ; 0x3c786
	ld a, [wCurMusicByte]
	sub $d0
	ld e, a
	ld d, $0
	ld hl, MusicCommands_BankF
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

MusicCommands_BankF: ; 0x3c797
	dw Music_Octave_BankF
	dw Music_Octave_BankF
	dw Music_Octave_BankF
	dw Music_Octave_BankF
	dw Music_Octave_BankF
	dw Music_Octave_BankF
	dw Music_Octave_BankF
	dw Music_Octave_BankF
	dw Music_NoteType_BankF
	dw Music_Transpose_BankF
	dw Music_Tempo_BankF
	dw Music_DutyCycle_BankF
	dw Music_VolumeEnvelope_BankF
	dw Music_PitchSweep_BankF
	dw Music_DutyCyclePattern_BankF
	dw Music_ToggleSFX_BankF
	dw Music_PitchSlide_BankF
	dw Music_Vibrato_BankF
	dw MusicE2_BankF
	dw Music_ToggleNoise_BankF
	dw Music_ForceStereoPanning_BankF
	dw Music_Volume_BankF
	dw Music_PitchOffset_BankF
	dw MusicE7_BankF
	dw MusicE8_BankF
	dw Music_TempoRelative_BankF
	dw MusicEA_BankF
	dw MusicEB_BankF
	dw Music_SFXPriorityOn_BankF
	dw Music_SFXPriorityOff_BankF
	dw MusicEE_BankF
	dw MusicEF_BankF
	dw MusicF0_BankF
	dw MusicF1_BankF
	dw MusicF2_BankF
	dw MusicF3_BankF
	dw MusicF4_BankF
	dw MusicF5_BankF
	dw MusicF6_BankF
	dw MusicF7_BankF
	dw MusicF8_BankF
	dw MusicF9_BankF
	dw Music_SetCondition_BankF
	dw Music_JumpIf_BankF
	dw Music_Jump_BankF
	dw Music_Loop_BankF
	dw Music_Call_BankF
	dw Music_Ret_BankF

MusicE7_BankF: ; 0x3c7f7
MusicE8_BankF:
MusicEA_BankF:
MusicEB_BankF:
MusicEE_BankF:
MusicEF_BankF:
MusicF0_BankF:
MusicF1_BankF:
MusicF2_BankF:
MusicF3_BankF:
MusicF4_BankF:
MusicF5_BankF:
MusicF6_BankF:
MusicF7_BankF:
MusicF8_BankF:
MusicF9_BankF:
; unimplemented commands
	ret

Music_Ret_BankF: ; 0x3c7f8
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

Music_Call_BankF: ; 0x3c80d
	call GetMusicByte_BankF
	ld e, a
	call GetMusicByte_BankF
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

Music_Jump_BankF: ; 0x3c833
	call GetMusicByte_BankF
	ld e, a
	call GetMusicByte_BankF
	ld d, a
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ret

Music_Loop_BankF: ; 0x3c843
	call GetMusicByte_BankF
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
	call GetMusicByte_BankF
	ld e, a
	call GetMusicByte_BankF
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

Music_SetCondition_BankF: ; 0x3c885
	call GetMusicByte_BankF
	ld hl, CHANNEL_CONDITION
	add hl, bc
	ld [hl], a
	ret

Music_JumpIf_BankF: ; 0x3c88e
	call GetMusicByte_BankF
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
	call GetMusicByte_BankF
	ld e, a
	call GetMusicByte_BankF
	ld d, a
	ld hl, CHANNEL_MUSIC_ADDRESS
	add hl, bc
	ld [hl], e
	inc hl
	ld [hl], d
	ret

MusicE2_BankF: ; 0x3c8b5
	call GetMusicByte_BankF
	ld hl, CHANNEL_NOTE_CUTOFF_DELAY
	add hl, bc
	ld [hl], a
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_UNKN_0B, [hl]
	ret

Music_Vibrato_BankF: ; 0x3c8c4
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_VIBRATO, [hl]
	ld hl, CHANNEL_FLAGS3
	add hl, bc
	res SOUND_VIBRATO_DIR, [hl]
	call GetMusicByte_BankF
	ld hl, CHANNEL_VIBRATO_DELAY
	add hl, bc
	ld [hl], a
	ld hl, CHANNEL_VIBRATO_DELAY_COUNT
	add hl, bc
	ld [hl], a
	call GetMusicByte_BankF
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

Music_PitchSlide_BankF: ; 0x3c8ff
	call GetMusicByte_BankF
	ld [wCurNoteDuration], a
	call GetMusicByte_BankF
	ld d, a
	and $f
	ld e, a
	ld a, d
	swap a
	and $f
	ld d, a
	call GetFrequency_BankF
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

Music_PitchOffset_BankF: ; 0x3c926
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_PITCH_OFFSET, [hl]
	ld hl, CHANNEL_PITCH_OFFSET + 1
	add hl, bc
	call GetMusicByte_BankF
	ld [hld], a
	call GetMusicByte_BankF
	ld [hl], a
	ret

Music_DutyCyclePattern_BankF: ; 0x3c939
	ld hl, CHANNEL_FLAGS2
	add hl, bc
	set SOUND_DUTY_LOOP, [hl]
	call GetMusicByte_BankF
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

Music_ToggleSFX_BankF: ; 0x3c951
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_SFX, [hl]
	jr z, .on
	res SOUND_SFX, [hl]
	ret

.on
	set SOUND_SFX, [hl]
	ret

Music_ToggleNoise_BankF: ; 0x3c95f
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	bit SOUND_NOISE, [hl]
	jr z, .on
	res SOUND_NOISE, [hl]
	ret

.on
	set SOUND_NOISE, [hl]
	call GetMusicByte_BankF
	ld [wSFXNoiseSampleSet], a
	ret

Music_NoteType_BankF: ; 0x3c973
	call GetMusicByte_BankF
	ld hl, CHANNEL_NOTE_LENGTH
	add hl, bc
	ld [hl], a
	ld a, [wCurChannel]
	and $3
	cp $3
	ret z
	call Music_VolumeEnvelope_BankF
	ret

Music_PitchSweep_BankF: ; 0x3c987
	call GetMusicByte_BankF
	ld [wPitchSweep], a
	ld hl, CHANNEL_NOTE_FLAGS
	add hl, bc
	set NOTE_PITCH_SWEEP, [hl]
	ret

Music_DutyCycle_BankF: ; 0x3c994
	call GetMusicByte_BankF
	rrca
	rrca
	and $c0
	ld hl, CHANNEL_DUTY_CYCLE
	add hl, bc
	ld [hl], a
	ret

Music_VolumeEnvelope_BankF: ; 0x3c9a1
	call GetMusicByte_BankF
	ld hl, CHANNEL_VOLUME_ENVELOPE
	add hl, bc
	ld [hl], a
	ret

Music_Tempo_BankF: ; 0x3c9aa
	call GetMusicByte_BankF
	ld d, a
	call GetMusicByte_BankF
	ld e, a
	call SetGlobalTempo_BankF
	ret

Music_Octave_BankF: ; 0x3c9b6
	ld hl, CHANNEL_OCTAVE
	add hl, bc
	ld a, [wCurMusicByte]
	and $7
	ld [hl], a
	ret

Music_Transpose_BankF: ; 0x3c9c1
	call GetMusicByte_BankF
	ld hl, CHANNEL_TRANSPOSITION
	add hl, bc
	ld [hl], a
	ret

Music_ForceStereoPanning_BankF: ; 0x3c9ca
	ld a, [wCurChannel]
	call SetLRTracks_BankF
	call GetMusicByte_BankF
	ld hl, CHANNEL_TRACKS
	add hl, bc
	and [hl]
	ld [hl], a
	ret

Music_Volume_BankF: ; 0x3c9da
	call GetMusicByte_BankF
	ld a, [wMusicFade]
	and a
	ret nz
	ld a, [wCurMusicByte]
	ld [wVolume], a
	ret

Music_TempoRelative_BankF: ; 0x3c9e9
	call GetMusicByte_BankF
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
	call SetGlobalTempo_BankF
	ret

Music_SFXPriorityOn_BankF: ; 0x3ca05
	ld a, $1
	ld [wSFXPriority], a
	ret

Music_SFXPriorityOff_BankF: ; 0x3ca0b
	xor a
	ld [wSFXPriority], a
	ret

GetMusicByte_BankF: ; 0x3ca10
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

GetFrequency_BankF: ; 0x3ca2b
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
	ld de, FrequencyTable_BankF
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

SetNoteDuration_BankF: ; 0x3ca5b
	inc a
	ld e, a
	ld d, $0
	ld hl, CHANNEL_NOTE_LENGTH
	add hl, bc
	ld a, [hl]
	ld l, $0
	call SetNoteDuration_Multiply_BankF
	ld a, l
	ld hl, CHANNEL_TEMPO
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	ld hl, CHANNEL_NOTE_DURATION_MODIFIER
	add hl, bc
	ld l, [hl]
	call SetNoteDuration_Multiply_BankF
	ld e, l
	ld d, h
	ld hl, CHANNEL_NOTE_DURATION_MODIFIER
	add hl, bc
	ld [hl], e
	ld hl, CHANNEL_NOTE_DURATION
	add hl, bc
	ld [hl], d
	ret

SetNoteDuration_Multiply_BankF: ; 0x3ca86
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

SetGlobalTempo_BankF: ; 0x3ca95
	push bc
	ld a, [wCurChannel]
	cp $4
	jr nc, .sfxChannels
	ld bc, wChannel1
	call Tempo_BankF
	ld bc, wChannel2
	call Tempo_BankF
	ld bc, wChannel3
	call Tempo_BankF
	ld bc, wChannel4
	call Tempo_BankF
	jr .end

.sfxChannels
	ld bc, wChannel5
	call Tempo_BankF
	ld bc, wChannel6
	call Tempo_BankF
	ld bc, wChannel7
	call Tempo_BankF
	ld bc, wChannel8
	call Tempo_BankF
.end
	pop bc
	ret

Tempo_BankF: ; 0x3cad1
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

StartChannel_BankF: ; 0x3cadf
	call ResetPitchSweep_BankF
	ld a, [wCurLoadingChannel]
	jr .gotChannel

	ld a, [wCurChannel]
.gotChannel
	call SetLRTracks_BankF
	ld hl, CHANNEL_FLAGS1
	add hl, bc
	set SOUND_CHANNEL_ON, [hl]
	ret

SetLRTracks_BankF: ; 0x3caf4
	push de
	and $3
	ld e, a
	ld d, $0
	ld hl, MonoTracks_BankF
	add hl, de
	ld a, [hl]
	ld hl, CHANNEL_TRACKS
	add hl, bc
	ld [hl], a
	pop de
	ret

ResetPitchSweep_BankF: ; 0x3cb06
; Clears the pitch sweep when the channel being loaded is a pulse 1 channel (channel 1 or 5).
	ld a, [wCurLoadingChannel]
	and $3
	cp $0
	ret nz
	xor a
	ldh [rNR10], a
	ld [wPitchSweep], a
	ret

MusicOn_BankF: ; 0x3cb15
	ld a, $1
	ld [wMusicPlaying], a
	ret

MusicOff_BankF: ; 0x3cb1b
	xor a
	ld [wMusicPlaying], a
	ret

FrequencyTable_BankF:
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

WavePatterns_BankF:
INCLUDE "audio/wave_samples.asm"

Drumkits_BankF:
INCLUDE "audio/drumkits.asm"

MonoTracks_BankF: ; 0x3cc8e
	db $11, $22, $44, $88

ChannelPointers_BankF: ; 0x3cc92
	dw wChannel1
	dw wChannel2
	dw wChannel3
	dw wChannel4
	dw wChannel5
	dw wChannel6
	dw wChannel7
	dw wChannel8

SongHeaderPointers_BankF: ; 0x3cca2
	dw Music_Nothing0F
	dw Music_RedField
	dw Music_CatchEmRed
	dw Music_HurryUpRed
	dw Music_Pokedex
	dw Music_GastlyInTheGraveyard
	dw Music_HaunterInTheGraveyard
	dw Music_GengarInTheGraveyard

INCLUDE "audio/music/nothing0f.asm"
INCLUDE "audio/music/redfield.asm"
INCLUDE "audio/music/catchemred.asm"
INCLUDE "audio/music/pokedex.asm"
INCLUDE "audio/music/hurryupred.asm"
INCLUDE "audio/music/gastlyinthegraveyard.asm"
INCLUDE "audio/music/haunterinthegraveyard.asm"
INCLUDE "audio/music/gengarinthegraveyard.asm"

SoundEffects_BankF: ; 0x3e3ce
	dw Sfx_SoundEffect0_BankF
	dw Sfx_SoundEffect1_BankF
	dw Sfx_SoundEffect2_BankF
	dw Sfx_SoundEffect3_BankF
	dw Sfx_SoundEffect4_BankF
	dw Sfx_SoundEffect5_BankF
	dw Sfx_SoundEffect6_BankF
	dw Sfx_SoundEffect7_BankF
	dw Sfx_SoundEffect8_BankF
	dw Sfx_SoundEffect9_BankF
	dw Sfx_SoundEffect10_BankF
	dw Sfx_SoundEffect11_BankF
	dw Sfx_SoundEffect12_BankF
	dw Sfx_SoundEffect13_BankF
	dw Sfx_SoundEffect14_BankF
	dw Sfx_SoundEffect15_BankF
	dw Sfx_SoundEffect16_BankF
	dw Sfx_SoundEffect17_BankF
	dw Sfx_SoundEffect18_BankF
	dw Sfx_SoundEffect19_BankF
	dw Sfx_SoundEffect20_BankF
	dw Sfx_SoundEffect21_BankF
	dw Sfx_SoundEffect22_BankF
	dw Sfx_SoundEffect23_BankF
	dw Sfx_SoundEffect24_BankF
	dw Sfx_SoundEffect25_BankF
	dw Sfx_SoundEffect26_BankF
	dw Sfx_SoundEffect27_BankF
	dw Sfx_SoundEffect28_BankF
	dw Sfx_SoundEffect29_BankF
	dw Sfx_SoundEffect30_BankF
	dw Sfx_SoundEffect31_BankF
	dw Sfx_SoundEffect32_BankF
	dw Sfx_SoundEffect33_BankF
	dw Sfx_SoundEffect34_BankF
	dw Sfx_SoundEffect35_BankF
	dw Sfx_SoundEffect36_BankF
	dw Sfx_SoundEffect37_BankF
	dw Sfx_SoundEffect38_BankF
	dw Sfx_SoundEffect39_BankF
	dw Sfx_SoundEffect40_BankF
	dw Sfx_SoundEffect41_BankF
	dw Sfx_SoundEffect42_BankF
	dw Sfx_SoundEffect43_BankF
	dw Sfx_SoundEffect44_BankF
	dw Sfx_SoundEffect45_BankF
	dw Sfx_SoundEffect46_BankF
	dw Sfx_SoundEffect47_BankF
	dw Sfx_SoundEffect48_BankF
	dw Sfx_SoundEffect49_BankF
	dw Sfx_SoundEffect50_BankF
	dw Sfx_SoundEffect51_BankF
	dw Sfx_SoundEffect52_BankF
	dw Sfx_SoundEffect53_BankF
	dw Sfx_SoundEffect54_BankF
	dw Sfx_SoundEffect55_BankF
	dw Sfx_SoundEffect56_BankF
	dw Sfx_SoundEffect57_BankF
	dw Sfx_SoundEffect58_BankF
	dw Sfx_SoundEffect59_BankF
	dw Sfx_SoundEffect60_BankF
	dw Sfx_SoundEffect61_BankF
	dw Sfx_SoundEffect62_BankF
	dw Sfx_SoundEffect63_BankF
	dw Sfx_SoundEffect64_BankF
	dw Sfx_SoundEffect65_BankF
	dw Sfx_SoundEffect66_BankF
	dw Sfx_SoundEffect67_BankF
	dw Sfx_SoundEffect68_BankF
	dw Sfx_SoundEffect69_BankF
	dw Sfx_SoundEffect70_BankF
	dw Sfx_SoundEffect71_BankF
	dw Sfx_SoundEffect72_BankF
	dw Sfx_SoundEffect73_BankF
	dw Sfx_SoundEffect74_BankF
	dw Sfx_SoundEffect75_BankF
	dw Sfx_SoundEffect76_BankF
	dw Sfx_SoundEffect77_BankF

INCLUDE "audio/sfx_0f.asm"

CryBasePointers_BankF: ; 0x3ef63
	dw Cry_00_BankF
	dw Cry_01_BankF
	dw Cry_02_BankF
	dw Cry_03_BankF
	dw Cry_04_BankF
	dw Cry_05_BankF
	dw Cry_06_BankF
	dw Cry_07_BankF
	dw Cry_08_BankF
	dw Cry_09_BankF
	dw Cry_0A_BankF
	dw Cry_0B_BankF
	dw Cry_0C_BankF
	dw Cry_0D_BankF
	dw Cry_0E_BankF
	dw Cry_0F_BankF
	dw Cry_10_BankF
	dw Cry_11_BankF
	dw Cry_12_BankF
	dw Cry_13_BankF
	dw Cry_14_BankF
	dw Cry_15_BankF
	dw Cry_16_BankF
	dw Cry_17_BankF
	dw Cry_18_BankF
	dw Cry_19_BankF
	dw Cry_1A_BankF
	dw Cry_1B_BankF
	dw Cry_1C_BankF
	dw Cry_1D_BankF
	dw Cry_1E_BankF
	dw Cry_1F_BankF
	dw Cry_20_BankF
	dw Cry_21_BankF
	dw Cry_22_BankF
	dw Cry_23_BankF
	dw Cry_24_BankF
	dw Cry_25_BankF

CryData_BankF: ; 0x3efaf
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

INCLUDE "audio/cries_0f.asm"
