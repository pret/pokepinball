ResolveSeelBonusGameObjectCollisions: ; 0x25c5a
	call Func_25da3
	call TryCloseGate_SeelBonus
	ld a, [wSeelStageScore]
	cp 20
	jr c, .asm_25c98
	ld a, [wd794]
	cp $2
	jr nc, .asm_25c98
	ld a, BONUS_STAGE_ORDER_MEWTWO
	ld [wNextBonusStage], a
	ld de, MUSIC_NOTHING
	call PlaySong
	ld a, $1
	ld [wCompletedBonusStage], a
	call FillBottomMessageBufferWithBlackTile
	call EnableBottomText
	ld hl, wScrollingText3
	ld de, SeelStageClearedText
	call LoadScrollingText
	ld a, $2
	ld [wd794], a
	lb de, $4b, $2a
	call PlaySoundEffect
.asm_25c98
	ld a, [wd794]
	cp $2
	jr nz, .asm_25cb0
	ld a, [wSFXTimer]
	and a
	jr nz, .asm_25cb0
	ld de, MUSIC_SEEL_STAGE
	call PlaySong
	ld a, $5
	ld [wd794], a
.asm_25cb0
	ld a, [wd794]
	cp $2
	jr z, .asm_25cc1
	callba PlayLowTimeSfx
.asm_25cc1
	ld a, [wTimeRanOut]
	and a
	ret z
	xor a
	ld [wTimeRanOut], a
	ld a, $1
	ld [wFlippersDisabled], a
	call LoadFlippersPalette
	callba StopTimer
	ld a, $3
	ld [wd791], a
	ld a, [wd794]
	cp $5
	ret z
	ld a, $1
	ld [wd794], a
	ret

TryCloseGate_SeelBonus: ; 0x25ced
	ld a, [wSeelBonusClosedGate]
	and a
	ret nz
	ld a, [wBallXPos + 1]
	cp 138
	ret nc
	ld a, 1
	ld [wStageCollisionState], a
	ld [wSeelBonusClosedGate], a
	callba LoadStageCollisionAttributes
	call QueueGateGraphics_SeelBonus
	ret

QueueGateGraphics_SeelBonus: ; 0x25d0e
; Queues the tilemap for the gate that closes off the ball's launch lane.
; wStageCollisionState: $0 = open gate, $1 = closed gate.
	ld a, [wStageCollisionState]
	sla a
	ld c, a
	ld b, $0
	ld hl, GateTileDataPointers_SeelBonus_GameBoy
	ldh a, [hGameBoyColorFlag]
	and a
	jr z, .asm_25d21
	ld hl, GateTileDataPointers_SeelBonus_GameBoyColor
.asm_25d21
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, Bank(GateTileDataPointers_SeelBonus_GameBoy)
	call QueueGraphicsToLoad
	ret

GateTileDataPointers_SeelBonus_GameBoy:
	dw GateTileData_SeelBonus_GameBoy_Open
	dw GateTileData_SeelBonus_GameBoy_Closed

GateTileData_SeelBonus_GameBoy_Open: ; 0x25d2f
	db $01
	dw GateTileData_SeelBonus_GameBoy_Open_1

GateTileData_SeelBonus_GameBoy_Closed: ; 0x25d32
	db $01
	dw GateTileData_SeelBonus_GameBoy_Closed_1

GateTileData_SeelBonus_GameBoy_Open_1: ; 0x25d35
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $113
	db $1F, $20

	db $02 ; number of tiles
	dw vBGMap + $133
	db $1D, $1E

	db $03 ; number of tiles
	dw vBGMap + $152
	db $80, $1B, $1C

	db $02 ; number of tiles
	dw vBGMap + $172
	db $17, $18

	db $00 ; terminator

GateTileData_SeelBonus_GameBoy_Closed_1: ; 0x25d4e
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $113
	db $24, $F9

	db $02 ; number of tiles
	dw vBGMap + $133
	db $22, $04

	db $03 ; number of tiles
	dw vBGMap + $152
	db $36, $37, $FE

	db $02 ; number of tiles
	dw vBGMap + $172
	db $35, $F9

	db $00 ; terminator

GateTileDataPointers_SeelBonus_GameBoyColor:
	dw GateTileData_SeelBonus_GameBoyColor_Open
	dw GateTileData_SeelBonus_GameBoyColor_Closed

GateTileData_SeelBonus_GameBoyColor_Open: ; 0x25d6b
	db $01
	dw GateTileData_SeelBonus_GameBoyColor_Open_1

GateTileData_SeelBonus_GameBoyColor_Closed: ; 0x25d6e
	db $01
	dw GateTileData_SeelBonus_GameBoyColor_Closed_1

GateTileData_SeelBonus_GameBoyColor_Open_1: ; 0x25d71
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $113
	db $11, $10

	db $02 ; number of tiles
	dw vBGMap + $133
	db $0E, $0D

	db $03 ; number of tiles
	dw vBGMap + $152
	db $80, $0B, $0A

	db $02
	dw vBGMap + $172
	db $07, $06

	db $00 ; terminator

GateTileData_SeelBonus_GameBoyColor_Closed_1: ; 0x25d8a
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $113
	db $0F, $F4

	db $02 ; number of tiles
	dw vBGMap + $133
	db $0C, $FB

	db $03 ; number of tiles
	dw vBGMap + $152
	db $09, $08, $F8

	db $02
	dw vBGMap + $172
	db $04, $F4

	db $00 ; terminator

Func_25da3: ; 0x25da3
	ld a, [wd767]
	and a
	jp z, .asm_25e38
	xor a
	ld [wd767], a
	ld a, [wd768]
	sla a
	ld c, a
	sla a
	sla a
	add c
	ld c, a
	ld b, $0
	ld hl, wd76c
	add hl, bc
	ld d, h
	ld e, l
	ld a, $9
	ld [de], a
	dec de
	dec de
	dec de
	push bc
	ld hl, SeelHitAnimation
	call InitAnimation
	pop bc
	ld hl, wd76e
	add hl, bc
	ld a, [hl]
	ld [wd79c], a
	ld hl, wd770
	add hl, bc
	ld a, [hl]
	add $8
	ld [wd79e], a
	ld a, [wSeelStageStreak]
	cp 9
	jr nz, .asm_25df1
	ld a, 0
	ld [wSeelStageStreak], a
	ld [wd79a], a
.asm_25df1
	ld a, [wSeelStageStreak]
	dec a
	cp $ff
	jr z, .asm_25e04
	ld [wd79a], a
	ld de, wd79a
	call Func_261f9
	jr .asm_25e07

.asm_25e04
	ld [wd79a], a
.asm_25e07
	ld a, $33
	ld [wRumblePattern], a
	ld a, $8
	ld [wRumbleDuration], a
	lb de, $00, $30
	call PlaySoundEffect
	call Func_25e85
	ld hl, wSeelStageStreak
	inc [hl]
	ld a, [wSeelStageScore]
	cp 20
	ret nc
	ld hl, wSeelStageScore
	inc [hl]
	ld a, [wSeelStageStreak]
	dec a
	ld b, a
	ld a, [hl]
	add b
	ld [hl], a
	ld a, $1
	ld [wProgressSparkleVisible], a
	call UpdateProgressBar_SeelBonus
.asm_25e38
	ld de, wd76c
	call UpdateSeelAnimation
	ld de, wd776
	call UpdateSeelAnimation
	ld de, wd780
	call UpdateSeelAnimation
	ld a, [wSeelStageStreak]
	dec a
	cp $ff
	jr z, .asm_25e5d
	ld [wd79a], a
	ld de, wd79a
	call Func_26212
	jr .asm_25e60

.asm_25e5d
	ld [wd79a], a
.asm_25e60
	ld bc, $087a  ; again, probably one call for each Seel swimming around
	ld de, wd76d
	ld hl, wd772
	call UpdateSeelPosition
	ld bc, $087a
	ld de, wd777
	ld hl, wd77c
	call UpdateSeelPosition
	ld bc, $087a
	ld de, wd781
	ld hl, wd786
	call UpdateSeelPosition
	ret

Func_25e85: ; 0x25e85
	ld a, [wSeelStageStreak]
	inc a
	ld d, $1
	ld e, a
	ld a, $1
.asm_25e8e
	cp e
	jr z, .asm_25e96
	sla d
	inc a
	jr .asm_25e8e

.asm_25e96
	push de
	ld a, d
	cp $32
	jr nc, .asm_25ead
	ld bc, OneHundredThousandPoints
	callba AddBigBCD6FromQueueWithBallMultiplier
	pop de
	dec d
	jr .asm_25ebf

.asm_25ead
	ld bc, FiveMillionPoints
	callba AddBigBCD6FromQueueWithBallMultiplier
	pop de
	ld a, d
	sub $32
	ld d, a
.asm_25ebf
	ld a, d
	cp $0
	jr nz, .asm_25e96
	ret

UpdateSeelPosition: ; 0x25ec5
	dec de
	ld a, [de]
	cp $1
	jr z, .asm_25ece
	cp $4
	ret nz
.asm_25ece
	inc de
	push hl
	ld a, [hld]
	push af
	push bc
	ld a, [hl]
	and $f
	ld c, a
	ld b, $0
	ld hl, SeelSwimmingXDeltas
	add hl, bc
	pop bc
	pop af
	and a
	jr nz, .swimmingLeft
	ld a, [de]
	add [hl]
	ld [de], a
	inc de
	ld a, [de]
	adc $0
	ld [de], a
	pop hl
	cp c
	ret c
	ld a, $1
	ld [hl], a
	dec hl
	dec hl
	dec hl
	dec hl
	dec hl
	dec hl
	ld a, $7
	ld [hl], a
	dec hl
	dec hl
	dec hl
	ld d, h
	ld e, l
	ld hl, SeelTurnRightToLeftAnimation
	call InitAnimation
	ret

.swimmingLeft
	ld a, [de]
	sub [hl]
	ld [de], a
	inc de
	ld a, [de]
	sbc $0
	ld [de], a
	pop hl
	cp b
	ret nc
	xor a
	ld [hl], a
	dec hl
	dec hl
	dec hl
	dec hl
	dec hl
	dec hl
	ld a, $8
	ld [hl], a
	dec hl
	dec hl
	dec hl
	ld d, h
	ld e, l
	ld hl, SeelTurnLeftToRightAnimation
	call InitAnimation
	ret

SeelSwimmingXDeltas:
	db $31, $32, $33, $34, $35, $36, $37, $36, $35, $34, $33, $32, $33, $34, $35, $36
	db $37, $38, $39, $3A, $3B, $3A, $39, $38, $37, $36, $35, $34, $33, $32, $31, $30

UpdateSeelAnimation: ; 0x25f47
	ld a, [de]
	sla a
	ld c, a
	ld b, $0
	ld hl, SeelAnimationsTable
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push de
	dec de
	dec de
	dec de
	call UpdateAnimation
	pop de
	ret nc
	ld a, [de]
	rst JumpTable  ; calls JumpToFuncInTable
CallTable_25f5f: ; 0x25f5f
	dw Func_25f77
	dw Func_25fbe
	dw Func_25ff3
	dw Func_2602a
	dw Func_2604c
	dw Func_2607f
	dw Func_260b6
	dw Func_260d8
	dw Func_260e2
	dw Func_260ec
	dw Func_26109
	dw Func_26120

Func_25f77: ; 0x25f77
	dec de
	ld a, [de]
	cp $2
	ret nz
	push de
	inc de
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, [de]
	dec a
	ld [de], a
	ld a, $3
	jr z, .asm_25f8f
	pop de
	xor a
	jp Func_26137

.asm_25f8f
	ld hl, wSeelStageStreak
	ld [hl], $0
	call GenRandom
	bit 7, a
	jr z, .asm_25fa2
	inc de
	ld a, $1
	ld [de], a
	dec de
	jr .asm_25fa7

.asm_25fa2
	inc de
	ld a, $0
	ld [de], a
	dec de
.asm_25fa7
	inc de
	ld a, [de]
	and a
	jr z, .asm_25fb0
	ld a, $6
	jr .asm_25fb2

.asm_25fb0
	ld a, $3
.asm_25fb2
	push af
	lb de, $00, $31
	call PlaySoundEffect
	pop af
	pop de
	jp Func_26137

Func_25fbe: ; 0x25fbe
	dec de
	ld a, [de]
	cp $4
	ret nz
	push de
	inc de
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, [de]
	dec a
	ld [de], a
	jr z, .asm_25fd5
	pop de
	ld a, $1
	jp Func_26137

.asm_25fd5
	ld a, [wd791]
	cp $0
	jr z, .asm_25fe9
	ld a, $2
	ld [de], a
	pop de
	ld a, $4
	ld [de], a
	ld a, $1
	jp Func_26137
	ret ; unused instruction

.asm_25fe9
	ld hl, wd791
	inc [hl]
	pop de
	ld a, $2
	jp Func_26137

Func_25ff3: ; 0x25ff3
	dec de
	ld a, [de]
	cp $7
	ret nz
	xor a
	call Func_26137
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, [wSeelStageStreak]
	cp $6
	jr nc, .asm_26020
	cp $2
	jr nc, .asm_26016
	ld a, $3
	ld [de], a
	lb de, $00, $31
	call PlaySoundEffect
	ret

.asm_26016
	ld a, $2
	ld [de], a
	lb de, $00, $31
	call PlaySoundEffect
	ret

.asm_26020
	ld a, $1
	ld [de], a
	lb de, $00, $31
	call PlaySoundEffect
	ret

Func_2602a: ; 0x2602a
	dec de
	ld a, [de]
	cp $9
	ret nz
	ld a, $1
	call Func_26137
	inc de
	inc de
	inc de
	inc de
	inc de
	call GenRandom
	bit 7, a
	jr z, .asm_26044
	ld a, $3
	jr .asm_26046

.asm_26044
	ld a, $5
.asm_26046
	ld [de], a
	ld hl, wd791
	dec [hl]
	ret

Func_2604c: ; 0x2604c
	dec de
	ld a, [de]
	cp $4
	ret nz
	push de
	inc de
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, [de]
	dec a
	ld [de], a
	jr z, .asm_26063
	pop de
	ld a, $4
	jp Func_26137

.asm_26063
	ld a, [wd791]
	cp $0
	jr z, .asm_26075
	ld a, $2
	ld [de], a
	pop de
	ld a, $4
	ld [de], a
	jp Func_26137
	ret ; unused instruction

.asm_26075
	ld hl, wd791
	inc [hl]
	pop de
	ld a, $5
	jp Func_26137

Func_2607f: ; 0x2607f
	dec de
	ld a, [de]
	cp $7
	ret nz
	xor a
	call Func_26137
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, [wSeelStageStreak]
	cp $6
	jr nc, .asm_260ac
	cp $2
	jr nc, .asm_260a2
	ld a, $3
	ld [de], a
	lb de, $00, $31
	call PlaySoundEffect
	ret

.asm_260a2
	ld a, $2
	ld [de], a
	lb de, $00, $31
	call PlaySoundEffect
	ret

.asm_260ac
	ld a, $1
	ld [de], a
	lb de, $00, $31
	call PlaySoundEffect
	ret

Func_260b6: ; 0x260b6
	dec de
	ld a, [de]
	cp $9
	ret nz
	ld a, $4
	call Func_26137
	inc de
	inc de
	inc de
	inc de
	inc de
	call GenRandom
	bit 7, a
	jr z, .asm_260d0
	ld a, $3
	jr .asm_260d2

.asm_260d0
	ld a, $5
.asm_260d2
	ld [de], a
	ld hl, wd791
	dec [hl]
	ret

Func_260d8: ; 0x260d8
	dec de
	ld a, [de]
	cp $5
	ret nz
	ld a, $4
	jp Func_26137

Func_260e2: ; 0x260e2
	dec de
	ld a, [de]
	cp $5
	ret nz
	ld a, $1
	jp Func_26137

Func_260ec: ; 0x260ec
	dec de
	ld a, [de]
	cp $1
	ret nz
	push de
	inc de
	inc de
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, [de]
	and a
	jr z, .asm_26103
	pop de
	ld a, $b
	jp Func_26137

.asm_26103
	pop de
	ld a, $a
	jp Func_26137

Func_26109: ; 0x26109
	dec de
	ld a, [de]
	cp $7
	ret nz
	ld a, $1
	call Func_26137
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, $5
	ld [de], a
	ld hl, wd791
	dec [hl]
	ret

Func_26120: ; 0x26120
	dec de
	ld a, [de]
	cp $7
	ret nz
	ld a, $4
	call Func_26137
	inc de
	inc de
	inc de
	inc de
	inc de
	ld a, $5
	ld [de], a
	ld hl, wd791
	dec [hl]
	ret

Func_26137: ; 0x26137
	push af
	sla a
	ld c, a
	ld b, $0
	ld hl, SeelAnimationsTable
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push de
	dec de
	dec de
	call InitAnimation
	pop de
	inc de
	pop af
	ld [de], a
	ret

SeelAnimationsTable: ; 0x2614f
	dw SeelPeekingAnimation
	dw SeelSwimRightAnimation
	dw SeelEmergeRightAnimation
	dw SeelSubmergeRightAnimation
	dw SeelSwimLeftAnimation
	dw SeelEmergeLeftAnimation
	dw SeelSubmergeLeftAnimation
	dw SeelTurnRightToLeftAnimation
	dw SeelTurnLeftToRightAnimation
	dw SeelHitAnimation
	dw SeelSubmergeAfterHitRightAnimation
	dw SeelSubmergeAfterHitLeftAnimation

SeelPeekingAnimation:
	db $1C, SEELSPRITE_PEEKING_0
	db $1C, SEELSPRITE_PEEKING_1
	db $00 ; terminator

SeelSwimRightAnimation:
	db $0C, SEELSPRITE_SWIM_RIGHT_0
	db $08, SEELSPRITE_SWIM_RIGHT_1
	db $0C, SEELSPRITE_SWIM_RIGHT_2
	db $08, SEELSPRITE_SWIM_RIGHT_1
	db $00 ; terminator

SeelEmergeRightAnimation:
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_0
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_1
	db $05, SEELSPRITE_SHADOW_CIRCLE_0
	db $05, SEELSPRITE_SHADOW_CIRCLE_1
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $04, SEELSPRITE_EMERGE_0
	db $08, SEELSPRITE_EMERGE_1
	db $00 ; terminator

SeelSubmergeRightAnimation:
	db $08, SEELSPRITE_EMERGE_1
	db $04, SEELSPRITE_EMERGE_0
	db $06, SEELSPRITE_SPLASH
	db $10, SEELSPRITE_INVISIBLE
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $05, SEELSPRITE_SHADOW_CIRCLE_1
	db $05, SEELSPRITE_SHADOW_CIRCLE_0
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_2
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_3
	db $00 ; terminator

SeelSwimLeftAnimation:
	db $0C, SEELSPRITE_SWIM_LEFT_0
	db $08, SEELSPRITE_SWIM_LEFT_1
	db $0C, SEELSPRITE_SWIM_LEFT_2
	db $08, SEELSPRITE_SWIM_LEFT_1
	db $00 ; terminator

SeelEmergeLeftAnimation:
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_0
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_1
	db $05, SEELSPRITE_SHADOW_CIRCLE_0
	db $05, SEELSPRITE_SHADOW_CIRCLE_1
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $04, SEELSPRITE_EMERGE_0
	db $08, SEELSPRITE_EMERGE_1
	db $00 ; terminator

SeelSubmergeLeftAnimation:
	db $08, SEELSPRITE_EMERGE_1
	db $04, SEELSPRITE_EMERGE_0
	db $06, SEELSPRITE_SPLASH
	db $10, SEELSPRITE_INVISIBLE
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $05, SEELSPRITE_SHADOW_CIRCLE_1
	db $05, SEELSPRITE_SHADOW_CIRCLE_0
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_2
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_3
	db $00 ; terminator

SeelTurnRightToLeftAnimation:
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_0
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_1
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_2
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_3
	db $00 ; terminator

SeelTurnLeftToRightAnimation:
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_0
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_1
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_2
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_3
	db $00 ; terminator

SeelHitAnimation:
	db $10, SEELSPRITE_HIT
	db $00 ; terminator

SeelSubmergeAfterHitRightAnimation:
	db $06, SEELSPRITE_SPLASH
	db $10, SEELSPRITE_INVISIBLE
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $05, SEELSPRITE_SHADOW_CIRCLE_1
	db $05, SEELSPRITE_SHADOW_CIRCLE_0
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_2
	db $04, SEELSPRITE_TURN_LEFT_TO_RIGHT_3
	db $00 ; terminator

SeelSubmergeAfterHitLeftAnimation:
	db $06, SEELSPRITE_SPLASH
	db $10, SEELSPRITE_INVISIBLE
	db $06, SEELSPRITE_SHADOW_CIRCLE_2
	db $05, SEELSPRITE_SHADOW_CIRCLE_1
	db $05, SEELSPRITE_SHADOW_CIRCLE_0
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_2
	db $04, SEELSPRITE_TURN_RIGHT_TO_LEFT_3
	db $00 ; terminator

Func_261f9: ; 0x261f9
	ld a, $ff
	ld [wd795], a
	ld a, [de]
	sla a
	ld c, a
	ld b, $0
	ld hl, SeelMultiplierAnimations
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	dec de
	dec de
	dec de
	call InitAnimation
	ret

Func_26212: ; 0x26212
	ld a, [de]
	sla a
	ld c, a
	ld b, $0
	ld hl, SeelMultiplierAnimations
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push de
	dec de
	dec de
	dec de
	call UpdateAnimation
	pop de
	ret nc
	dec de
	ld a, [de]
	cp $a
	ret nz
	xor a
	ld [de], a
	ld [wd79c], a
	ld [wd79e], a
	ld a, a
	ld [wd795], a
	ret

SeelMultiplierAnimations:
	dw SeelMultiplierAnimation2
	dw SeelMultiplierAnimation2
	dw SeelMultiplierAnimation4
	dw SeelMultiplierAnimation8
	dw SeelMultiplierAnimation16
	dw SeelMultiplierAnimation32
	dw SeelMultiplierAnimation64
	dw SeelMultiplierAnimation128
	dw SeelMultiplierAnimation256

SeelMultiplierAnimation2:
	db $02, SEELMULTIPLIERSPRITE_2_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_2_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_2_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_2_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_2_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_2_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_2_FRAME_0
	db $00 ; terminator

SeelMultiplierAnimation4:
	db $02, SEELMULTIPLIERSPRITE_4_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_4_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_4_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_4_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_4_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_4_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_4_FRAME_0
	db $00 ; terminator

SeelMultiplierAnimation8:
	db $02, SEELMULTIPLIERSPRITE_8_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_8_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_8_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_8_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_8_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_8_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_8_FRAME_0
	db $00 ; terminator

SeelMultiplierAnimation16:
	db $02, SEELMULTIPLIERSPRITE_16_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_16_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_16_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_16_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_16_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_16_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_16_FRAME_0
	db $00 ; terminator

SeelMultiplierAnimation32:
	db $02, SEELMULTIPLIERSPRITE_32_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_32_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_32_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_32_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_32_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_32_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_32_FRAME_0
	db $00 ; terminator

SeelMultiplierAnimation64:
	db $02, SEELMULTIPLIERSPRITE_64_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_64_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_64_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_64_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_64_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_64_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_64_FRAME_0
	db $00 ; terminator

SeelMultiplierAnimation128:
	db $02, SEELMULTIPLIERSPRITE_128_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_128_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_128_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_128_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_128_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_128_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_128_FRAME_0
	db $00 ; terminator

SeelMultiplierAnimation256:
	db $02, SEELMULTIPLIERSPRITE_256_FRAME_0
	db $02, SEELMULTIPLIERSPRITE_256_FRAME_1
	db $02, SEELMULTIPLIERSPRITE_256_FRAME_2
	db $10, SEELMULTIPLIERSPRITE_256_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_256_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_256_FRAME_0
	db $04, SEELMULTIPLIERSPRITE_INVISIBLE
	db $04, SEELMULTIPLIERSPRITE_256_FRAME_0
	db $00 ; terminator

UpdateProgressBar_SeelBonus: ; 0x262f4
; Queues the tilemap for the progress bar along the top of the screen.
	ld a, [wSeelStageScore]
	ld c, a
	ld b, $0
.asm_262fa
	ld a, c
	and a
	jr z, .asm_26306
	ld a, b
	add $8
	ld b, a
	dec c
	ld a, c
	jr .asm_262fa

.asm_26306
	ld a, b
	and a
	jr z, .asm_2630c
	sub $8
.asm_2630c
	ld [wProgressSparkleXPos], a
	ld a, [wSeelStageStreak]
	and a
	jr z, .asm_2631b
	ld b, a
	ld a, [wSeelStageScore]
	inc a
	sub b
.asm_2631b
	ld [wProgressBarStreakStartSlot], a
	ld a, [wSeelStageScore]
	cp 21
	jr c, .asm_2632a
	ld a, 20
	ld [wSeelStageScore], a
.asm_2632a
	push af
	xor a
	ld [wProgressSparkleLoopCounter], a
	pop af
	sla a
	ld c, a
	ld b, $0
	ld hl, ProgressBarTileDataPointers_SeelBonus_GameBoy
	ldh a, [hGameBoyColorFlag]
	and a
	jr z, .asm_26340
	ld hl, ProgressBarTileDataPointers_SeelBonus_GameBoyColor
.asm_26340
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, Bank(ProgressBarTileDataPointers_SeelBonus_GameBoy)
	call QueueGraphicsToLoad
	ret

ProgressBarTileDataPointers_SeelBonus_GameBoy:
	dw ProgressBarTileData_SeelBonus_GameBoy_0
	dw ProgressBarTileData_SeelBonus_GameBoy_1
	dw ProgressBarTileData_SeelBonus_GameBoy_2
	dw ProgressBarTileData_SeelBonus_GameBoy_3
	dw ProgressBarTileData_SeelBonus_GameBoy_4
	dw ProgressBarTileData_SeelBonus_GameBoy_5
	dw ProgressBarTileData_SeelBonus_GameBoy_6
	dw ProgressBarTileData_SeelBonus_GameBoy_7
	dw ProgressBarTileData_SeelBonus_GameBoy_8
	dw ProgressBarTileData_SeelBonus_GameBoy_9
	dw ProgressBarTileData_SeelBonus_GameBoy_10
	dw ProgressBarTileData_SeelBonus_GameBoy_11
	dw ProgressBarTileData_SeelBonus_GameBoy_12
	dw ProgressBarTileData_SeelBonus_GameBoy_13
	dw ProgressBarTileData_SeelBonus_GameBoy_14
	dw ProgressBarTileData_SeelBonus_GameBoy_15
	dw ProgressBarTileData_SeelBonus_GameBoy_16
	dw ProgressBarTileData_SeelBonus_GameBoy_17
	dw ProgressBarTileData_SeelBonus_GameBoy_18
	dw ProgressBarTileData_SeelBonus_GameBoy_19
	dw ProgressBarTileData_SeelBonus_GameBoy_20

ProgressBarTileData_SeelBonus_GameBoy_0: ; 0x26374
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_0_1

ProgressBarTileData_SeelBonus_GameBoy_1: ; 0x26377
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_1_1

ProgressBarTileData_SeelBonus_GameBoy_2: ; 0x2637a
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_2_1

ProgressBarTileData_SeelBonus_GameBoy_3: ; 0x2637d
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_3_1

ProgressBarTileData_SeelBonus_GameBoy_4: ; 0x26380
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_4_1

ProgressBarTileData_SeelBonus_GameBoy_5: ; 0x26383
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_5_1

ProgressBarTileData_SeelBonus_GameBoy_6: ; 0x26386
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_6_1

ProgressBarTileData_SeelBonus_GameBoy_7: ; 0x26389
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_7_1

ProgressBarTileData_SeelBonus_GameBoy_8: ; 0x2638c
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_8_1

ProgressBarTileData_SeelBonus_GameBoy_9: ; 0x2638f
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_9_1

ProgressBarTileData_SeelBonus_GameBoy_10: ; 0x26392
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_10_1

ProgressBarTileData_SeelBonus_GameBoy_11: ; 0x26395
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_11_1

ProgressBarTileData_SeelBonus_GameBoy_12: ; 0x26398
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_12_1

ProgressBarTileData_SeelBonus_GameBoy_13: ; 0x2639b
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_13_1

ProgressBarTileData_SeelBonus_GameBoy_14: ; 0x2639e
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_14_1

ProgressBarTileData_SeelBonus_GameBoy_15: ; 0x263a1
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_15_1

ProgressBarTileData_SeelBonus_GameBoy_16: ; 0x263a4
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_16_1

ProgressBarTileData_SeelBonus_GameBoy_17: ; 0x263a7
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_17_1

ProgressBarTileData_SeelBonus_GameBoy_18: ; 0x263aa
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_18_1

ProgressBarTileData_SeelBonus_GameBoy_19: ; 0x263ad
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_19_1

ProgressBarTileData_SeelBonus_GameBoy_20: ; 0x263b0
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoy_20_1

ProgressBarTileData_SeelBonus_GameBoy_0_1: ; 0x263b3
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $01, $30, $31

	db $03 ; number of tiles
	dw vBGMap + $3
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $6
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_1_1: ; 0x263e0
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $30, $31

	db $03 ; number of tiles
	dw vBGMap + $3
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $6
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_2_1: ; 0x2640d
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $31

	db $03 ; number of tiles
	dw vBGMap + $3
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $6
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_3_1: ; 0x2643a
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $6
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_4_1: ; 0x26467
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $6
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_5_1: ; 0x26494
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $32

	db $03 ; number of tiles
	dw vBGMap + $6
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_6_1: ; 0x264c1
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_7_1: ; 0x264ee
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_8_1: ; 0x2651b
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $32

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_9_1: ; 0x26548
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_10_1: ; 0x26575
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_11_1: ; 0x265a2
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $32

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_12_1: ; 0x265cf
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $32, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_13_1: ; 0x265fc
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $32, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_14_1: ; 0x26629
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $3A, $32

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_15_1: ; 0x26656
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $32, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_16_1: ; 0x26683
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $3A, $32, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_17_1: ; 0x266b0
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $3A, $3A, $33

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_18_1: ; 0x266dd
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $3A, $3A, $3A

	db $02 ; number of tiles
	dw vBGMap + $12
	db $34, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_19_1: ; 0x2670a
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $3A, $3A, $3A

	db $02 ; number of tiles
	dw vBGMap + $12
	db $3B, $04

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoy_20_1: ; 0x26737
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $38, $39, $3A

	db $03 ; number of tiles
	dw vBGMap + $3
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $3A, $3A, $3A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $3A, $3A, $3A

	db $02 ; number of tiles
	dw vBGMap + $12
	db $3B, $38

	db $00 ; terminator

ProgressBarTileDataPointers_SeelBonus_GameBoyColor:
	dw ProgressBarTileData_SeelBonus_GameBoyColor_0
	dw ProgressBarTileData_SeelBonus_GameBoyColor_1
	dw ProgressBarTileData_SeelBonus_GameBoyColor_2
	dw ProgressBarTileData_SeelBonus_GameBoyColor_3
	dw ProgressBarTileData_SeelBonus_GameBoyColor_4
	dw ProgressBarTileData_SeelBonus_GameBoyColor_5
	dw ProgressBarTileData_SeelBonus_GameBoyColor_6
	dw ProgressBarTileData_SeelBonus_GameBoyColor_7
	dw ProgressBarTileData_SeelBonus_GameBoyColor_8
	dw ProgressBarTileData_SeelBonus_GameBoyColor_9
	dw ProgressBarTileData_SeelBonus_GameBoyColor_10
	dw ProgressBarTileData_SeelBonus_GameBoyColor_11
	dw ProgressBarTileData_SeelBonus_GameBoyColor_12
	dw ProgressBarTileData_SeelBonus_GameBoyColor_13
	dw ProgressBarTileData_SeelBonus_GameBoyColor_14
	dw ProgressBarTileData_SeelBonus_GameBoyColor_15
	dw ProgressBarTileData_SeelBonus_GameBoyColor_16
	dw ProgressBarTileData_SeelBonus_GameBoyColor_17
	dw ProgressBarTileData_SeelBonus_GameBoyColor_18
	dw ProgressBarTileData_SeelBonus_GameBoyColor_19
	dw ProgressBarTileData_SeelBonus_GameBoyColor_20

ProgressBarTileData_SeelBonus_GameBoyColor_0: ; 0x2678e
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_0_1

ProgressBarTileData_SeelBonus_GameBoyColor_1: ; 0x26791
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_1_1

ProgressBarTileData_SeelBonus_GameBoyColor_2: ; 0x26794
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_2_1

ProgressBarTileData_SeelBonus_GameBoyColor_3: ; 0x26797
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_3_1

ProgressBarTileData_SeelBonus_GameBoyColor_4: ; 0x2679a
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_4_1

ProgressBarTileData_SeelBonus_GameBoyColor_5: ; 0x2679d
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_5_1

ProgressBarTileData_SeelBonus_GameBoyColor_6: ; 0x267a0
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_6_1

ProgressBarTileData_SeelBonus_GameBoyColor_7: ; 0x267a3
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_7_1

ProgressBarTileData_SeelBonus_GameBoyColor_8: ; 0x267a6
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_8_1

ProgressBarTileData_SeelBonus_GameBoyColor_9: ; 0x267a9
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_9_1

ProgressBarTileData_SeelBonus_GameBoyColor_10: ; 0x267ac
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_10_1

ProgressBarTileData_SeelBonus_GameBoyColor_11: ; 0x267af
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_11_1

ProgressBarTileData_SeelBonus_GameBoyColor_12: ; 0x267b2
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_12_1

ProgressBarTileData_SeelBonus_GameBoyColor_13: ; 0x267b5
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_13_1

ProgressBarTileData_SeelBonus_GameBoyColor_14: ; 0x267b8
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_14_1

ProgressBarTileData_SeelBonus_GameBoyColor_15: ; 0x267bb
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_15_1

ProgressBarTileData_SeelBonus_GameBoyColor_16: ; 0x267be
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_16_1

ProgressBarTileData_SeelBonus_GameBoyColor_17: ; 0x267c1
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_17_1

ProgressBarTileData_SeelBonus_GameBoyColor_18: ; 0x267c4
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_18_1

ProgressBarTileData_SeelBonus_GameBoyColor_19: ; 0x267c7
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_19_1

ProgressBarTileData_SeelBonus_GameBoyColor_20: ; 0x267ca
	db $01
	dw ProgressBarTileData_SeelBonus_GameBoyColor_20_1

ProgressBarTileData_SeelBonus_GameBoyColor_0_1: ; 0x267cd
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $FB, $18, $19

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_1_1: ; 0x267fa
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $18, $19

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_2_1: ; 0x26827
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $19

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_3_1: ; 0x26854
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_4_1: ; 0x26881
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_5_1: ; 0x268ae
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1A

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_6_1: ; 0x268db
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_7_1: ; 0x26908
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_8_1: ; 0x26935
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1A

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_9_1: ; 0x26962
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_10_1: ; 0x2698f
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_11_1: ; 0x269bc
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1A

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_12_1: ; 0x269e9
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1A, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_13_1: ; 0x26a16
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1A, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_14_1: ; 0x26a43
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1D, $1A

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_15_1: ; 0x26a70
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1A, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_16_1: ; 0x26a9d
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1D, $1A, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_17_1: ; 0x26aca
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1D, $1D, $19

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_18_1: ; 0x26af7
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1D, $1D, $1D

	db $02 ; number of tiles
	dw vBGMap + $12
	db $18, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_19_1: ; 0x26b24
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1D, $1D, $1D

	db $02 ; number of tiles
	dw vBGMap + $12
	db $1E, $FB

	db $00 ; terminator

ProgressBarTileData_SeelBonus_GameBoyColor_20_1: ; 0x26b51
	dw LoadQueuedTileIds
	db $14 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap
	db $1B, $1C, $1D

	db $03 ; number of tiles
	dw vBGMap + $3
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $6
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $9
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $C
	db $1D, $1D, $1D

	db $03 ; number of tiles
	dw vBGMap + $F
	db $1D, $1D, $1D

	db $02 ; number of tiles
	dw vBGMap + $12
	db $1E, $1B

	db $00 ; terminator
