_LoadStageDataBlueFieldTop: ; 0x1c165
	call QueuePinballUpgradeTriggersGraphics_BlueField
	call UpdateSpinnerChargeGraphics_BlueField
	call LoadEvolutionTrinketGraphics_BlueField
	call QueueSlotCaveCoverGraphics_BlueField
	callba LoadBallGraphics
	ld a, $1
	ld [wBlueStageForceFieldGfxNeedsLoading], a
	call UpdateForceFieldGraphics
	callba LoadTimerGraphics
	call Func_1c203
	ret

_LoadStageDataBlueFieldBottom: ; 0x1c191
	call Func_1c1db
	call QueueBillboardGraphics_BlueField
	call Func_1c2cb
	call QueueCAVELightsGraphics_BlueField
	call LoadBillboardStatusBarGraphics_BlueField
	call Func_1c305
	call LoadEvolutionTrinketGraphics_BlueField
	callba QueueAgainTextGraphics
	callba DrawBallSaverIcon
	call QueuePsyduckOrPoliwagGraphics
	call QueueBonusMultiplierRailingGraphics_BlueField
	call QueueSlotCaveCoverGraphics_BlueField
	callba LoadBallGraphics
	callba LoadTimerGraphics
	call Func_1c203
	ret

Func_1c1db: ; 0x1c1db
	ld a, [wBlueStageForceFieldFlippedDown]
	cp $0
	ret z
	ld a, $1
	ld [wBlueStageForceFieldGfxNeedsLoading], a
	ld a, $0
	ld [wBlueStageForceFieldFlippedDown], a
	ld a, [wBlueStageForceFieldDirection]
	cp $2  ; down direction
	ret nz
	ld a, $0
	ld [wBlueStageForceFieldDirection], a
	ld a, $1  ; right direction
	ld [wd64a], a
	xor a
	ld [wd649], a
	ld [wd648], a
	ret

Func_1c203: ; 0x1c203
	ld a, $ff
	ld [wWhichAnimatedShellder], a
	ld [wWhichBumperGfx], a
	ld a, [wBallXPos + 1]
	ld [wd4c5], a
	ld a, [wBallYPos + 1]
	ld [wd4c6], a
	ld a, [wBallRotation]
	ld [wd4c7], a
	ret

QueueBonusMultiplierRailingGraphics_BlueField: ; 0x1c21e
	ld a, $ff
	ld [wd60e], a
	ld [wd60f], a
	ld a, [wBonusMultiplierTensDigit]
	call _QueueBonusMultiplierRailingGraphics_BlueField
	ld a, [wBonusMultiplierOnesDigit]
	add $14
	call _QueueBonusMultiplierRailingGraphics_BlueField
	ret

QueuePsyduckOrPoliwagGraphics: ; 0x1c235
	ld a, [wLeftMapMovePoliwagAnimationCounter]
	and a
	jr z, .asm_1c249
	ld a, $54
	ld [wStageCollisionMap + $e3], a
	ld a, $55
	ld [wStageCollisionMap + $103], a
	ld a, $1
	jr .asm_1c24a

.asm_1c249
	xor a
.asm_1c24a
	call _QueuePsyduckOrPoliwagGraphics
	ld a, [wLeftMapMoveCounter]
	call QueuePsyduckOrPoliwagNumberGraphics
	ldh a, [hGameBoyColorFlag]
	and a
	jr z, .asm_1c267
	ld a, [wLeftMapMoveCounter]
	cp $0
	jr z, .asm_1c264
	ld b, $7
	add b
	jr .asm_1c269

.asm_1c264
	xor a
	jr .asm_1c269

.asm_1c267
	ld a, $8
.asm_1c269
	call QueuePsyduckOrPoliwagNumberGraphics
	ld a, [wRightMapMovePsyduckFrame]
	and a
	jr z, .asm_1c295
	ld a, $52
	ld [wStageCollisionMap + $f0], a
	ld a, $53
	ld [wStageCollisionMap + $110], a
	ld a, [wd644]
	and a
	jr z, .asm_1c28a
	ld a, [wMapMoveDirection]
	and a
	jr nz, .asm_1c2bd
	jr .asm_1c291

.asm_1c28a
	ld a, [wRightMapMoveCounter]
	add $3
	jr .asm_1c297

.asm_1c291
	ld a, $3
	jr .asm_1c297

.asm_1c295
	ld a, $2
.asm_1c297
	call _QueuePsyduckOrPoliwagGraphics
	ld a, [wRightMapMoveCounter]
	add $4
	call QueuePsyduckOrPoliwagNumberGraphics
	ldh a, [hGameBoyColorFlag]
	and a
	jr z, .asm_1c2b7
	ld a, [wRightMapMoveCounter]
	cp $0
	jr z, .asm_1c2b3
	ld b, $a
	add b
	jr .asm_1c2b9

.asm_1c2b3
	ld a, $4
	jr .asm_1c2b9

.asm_1c2b7
	ld a, $9
.asm_1c2b9
	call QueuePsyduckOrPoliwagNumberGraphics
	ret

.asm_1c2bd
	ld a, $6
	call _QueuePsyduckOrPoliwagGraphics
	ld a, [wRightMapMoveCounter]
	add $4
	call QueuePsyduckOrPoliwagNumberGraphics
	ret

Func_1c2cb: ; 0x1c2cb
	ld a, [wCurrentStage]
	bit 0, a
	ret z
	ld bc, $0000
.asm_1c2d4
	push bc
	ld hl, wIndicatorStates
	add hl, bc
	ld a, [hl]
	res 7, a
	call QueueArrowIndicatorGraphics_BlueStage
	pop bc
	inc c
	ld a, c
	cp $2
	jr nz, .asm_1c2d4
	ld bc, $0002
.asm_1c2e9
	push bc
	ld hl, wIndicatorStates
	add hl, bc
	ld a, [hl]
	push af
	ld hl, wd648
	add hl, bc
	dec hl
	dec hl
	ld a, [hl]
	ld d, a
	pop af
	add d
	call QueueArrowIndicatorGraphics_BlueStage
	pop bc
	inc c
	ld a, c
	cp $5
	jr nz, .asm_1c2e9
	ret

Func_1c305: ; 0x1c305
	ld a, [wInSpecialMode]
	and a
	ret z
	ld a, [wSpecialMode]
	cp SPECIAL_MODE_MAP_MOVE
	ret z
	ld a, [wd5c6]
	and a
	jr nz, .asm_1c31f
	ld a, [wCapturingMon]
	and a
	jr nz, .asm_1c31f
	jp Func_1c3ca

.asm_1c31f
	callba Func_1c3ac
	callba QueueMonAnimatedPic
	ldh a, [hGameBoyColorFlag]
	and a
	callba nz, QueueMonAnimatedPalettes
	ld a, [wCapturingMon]
	and a
	ret z
	ld a, BANK(BallCaptureSmoke2Gfx)
	ld hl, BallCaptureSmoke2Gfx
	ld de, vTilesOB tile $7e
	ld bc, $0020
	call FarCopyData
	ld a, BANK(BallCaptureSmokeGfx)
	ld hl, BallCaptureSmokeGfx
	ld de, vTilesSH tile $10
	ld bc, $0180
	call FarCopyData
	ld a, [wBallType]
	cp GREAT_BALL
	jr nc, .notPokeball
	ld a, Bank(PinballPokeballShakeGfx)
	ld hl, PinballPokeballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call FarCopyData
	ret

.notPokeball
	cp ULTRA_BALL
	jr nc, .notGreatball
	ld a, Bank(PinballGreatballShakeGfx)
	ld hl, PinballGreatballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call FarCopyData
	ret

.notGreatball
	cp MASTER_BALL
	jr nc, .notUltraBall
	ld a, Bank(PinballUltraballShakeGfx)
	ld hl, PinballUltraballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call FarCopyData
	ret

.notUltraBall
	ld a, Bank(PinballMasterballShakeGfx)
	ld hl, PinballMasterballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call FarCopyData
	ret

Func_1c3ac: ; 0x1c3ac
	ld a, $80
	hlCoord 7, 4, vBGMap
	call Func_1c3c3
	hlCoord 7, 5, vBGMap
	call Func_1c3c3
	hlCoord 7, 6, vBGMap
	call Func_1c3c3
	hlCoord 7, 7, vBGMap
	; fall through

Func_1c3c3: ; 0x1c3c3
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ret

Func_1c3ca: ; 0x1c3ca
	ld hl, wBillboardTilesIlluminationStates
	ld b, $18
.asm_1c3cf
	ld a, [hli]
	xor $1
	ld [hli], a
	dec b
	jr nz, .asm_1c3cf
	callba UpdateBillboardPicIllumination
	ldh a, [hGameBoyColorFlag]
	and a
	callba nz, QueueMonBillboardPalettes
	ret

LoadEvolutionTrinketGraphics_BlueField: ; 0x1c3ee
	ld a, [wInSpecialMode]
	and a
	ret z
	ld a, [wSpecialMode]
	cp SPECIAL_MODE_EVOLUTION
	ret nz
	ld a, [wNumEvolutionTrinkets]
	cp $3
	ret z
	ld a, [wCurrentStage]
	bit 0, a
	jr nz, .asm_1c416
	ld a, BANK(EvolutionTrinketsGfx)
	ld hl, EvolutionTrinketsGfx
	ld de, vTilesOB tile $60
	ld bc, $00e0
	call FarCopyData
	jr .asm_1c424

.asm_1c416
	ld a, BANK(EvolutionTrinketsGfx)
	ld hl, EvolutionTrinketsGfx
	ld de, vTilesOB tile $20
	ld bc, $00e0
	call FarCopyData
.asm_1c424
	ld a, [wEvolutionObjectsDisabled]
	and a
	ret z
	ldh a, [hGameBoyColorFlag]
	and a
	ret z
	ld a, BANK(EvolutionTrinketPalettes)
	ld hl, EvolutionTrinketPalettes
	ld de, $0070
	ld bc, $0010
	call FarCopyCGBPals
	ret

LoadBillboardStatusBarGraphics_BlueField: ; 0x1c43c
	ld a, [wInSpecialMode]
	and a
	jr z, .asm_1c458
	ld a, [wSpecialMode]
	and a
	jr nz, .asm_1c450
	ld a, [wNumMonHits]
	and a
	call nz, Func_1c46d
	ret

.asm_1c450
	cp SPECIAL_MODE_EVOLUTION
	jr nz, .asm_1c458
	call Func_1c47d
	ret

.asm_1c458
	ld a, [wPreviousNumPokeballs]
	call QueuePokeballsGraphics_BlueField
	ld a, BANK(CaughtPokeballGfx)
	ld hl, CaughtPokeballGfx
	ld de, vTilesSH tile $2e
	ld bc, $0020
	call FarCopyData
	ret

Func_1c46d: ; 0x1c46d
	push af
	callba QueueCatchTextGfx
	pop af
	dec a
	jr nz, Func_1c46d
	ret

Func_1c47d: ; 0x1c47d
	ld de, $0000
	ld a, [wNumEvolutionTrinkets]
	and a
	ret z
	ld b, a
.asm_1c486
	ld a, [wCurrentEvolutionType]
	call Func_1c491
	inc de
	dec b
	jr nz, .asm_1c486
	ret

Func_1c491: ; 0x1c491
	push bc
	push de
	dec a
	ld c, a
	ld b, $0
	swap c
	sla c
	ld hl, EvolutionProgressIconsGfx
	add hl, bc
	swap e
	sla e
	push hl
	ld hl, vTilesSH tile $2e
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld bc, $0020
	ld a, BANK(EvolutionProgressIconsGfx)
	call FarCopyData
	pop de
	pop bc
	ret

QueueBillboardGraphics_BlueField: ; 0x1c4b6
	ld a, [wInSpecialMode]
	and a
	jr nz, .asm_1c4f0
	ld a, [wOpenedSlotByGetting3Pokeballs]
	and a
	jr z, .asm_1c4d2
	ld a, [wNextBonusStage]
	add $15
	callba QueueBillboardTileData
	ret

.asm_1c4d2
	ld a, [wOpenedSlotByGetting4CAVELights]
	and a
	jr z, .asm_1c4e5
	ld a, $1a
	callba QueueBillboardTileData
	ret

.asm_1c4e5
	callba QueueMapBillboardTileData
	ret

.asm_1c4f0
	ld a, [wSpecialMode]
	cp SPECIAL_MODE_MAP_MOVE
	ret nz
	ld a, [wSpecialModeState]
	cp $3
	jr nz, .asm_1c508
	callba QueueMapBillboardTileData
	ret

.asm_1c508
	ld a, [wSlotIsOpen]
	and a
	ld a, $14
	jr nz, .asm_1c515
	ld a, [wMapMoveDirection]
	add $12
.asm_1c515
	callba QueueBillboardTileData
	ret
