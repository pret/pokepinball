CheckSpecialModeColision: ; 0x10000
	ld c, a
	ld a, [wInSpecialMode] ;special mode in c
	and a
	ret z ;if mot in special mode, ret
	ld a, c
	ld [wSpecialModeCollisionID], a
	ld a, [wSpecialMode]
	cp SPECIAL_MODE_EVOLUTION ;branch based on mode
	jp z, HandleEvoModeCollision ;call evo mode logic
	cp SPECIAL_MODE_MAP_MOVE
	jr nz, .CatchMode  ;call catch mode logic
	callba HandleMapModeCollision ;call map move logic
	ret

.CatchMode
	ld a, [wCurrentStage]
	call CallInFollowingTable
HandleCatchEmCollisionCallTable: ; 0x10027
	padded_dab HandleRedCatchEmCollision ; STAGE_RED_FIELD_TOP
	padded_dab HandleRedCatchEmCollision ; STAGE_RED_FIELD_BOTTOM
	padded_dab HandleRedCatchEmCollision
	padded_dab HandleRedCatchEmCollision
	padded_dab HandleBlueCatchEmCollision ; STAGE_BLUE_FIELD_TOP
	padded_dab HandleBlueCatchEmCollision ; STAGE_BLUE_FIELD_BOTTOM

StartCatchEmMode: ; 0x1003f
	ld a, [wInSpecialMode]  ; current game mode?
	and a
	ret nz  ; don't start catch 'em mode if we're already doing something like Map Move mode
	ld a, $1
	ld [wInSpecialMode], a  ; set special mode flag
	xor a
	ld [wSpecialMode], a
	ld [wSpecialModeState], a
	ld a, [wCurrentStage]
	sla a
	ld c, a ;store twice current stage to use a pointer offset
	ld b, $0
	push bc
	ld hl, WildMonOffsetsPointers
	add hl, bc
	ld a, [hli] ;hl = pointer to wild mon pointer table
	ld h, [hl]
	ld l, a
	ld a, [wCurrentMap]
	sla a
	ld c, a
	add hl, bc ;go to correct location in table
	ld a, [hli]
	ld c, a
	ld a, [hl]
	ld b, a ;bc = offset needed to reach correct wild table
	pop de ;pop current stage offset
	ld hl, WildMonPointers
	add hl, de
	ld a, [hli] ;fetch start od correct wilds table, place in hl
	ld h, [hl]
	ld l, a
	add hl, bc
	call GenRandom
	and $f
	call CheckForMew ;a = $10 if mew, else is less
	ld c, a
	ld b, $0
	add hl, bc
	ld a, [wRareMonsFlag]  ; this gets set to $08 when the rare mons should be used.
	sla a
	ld c, a
	add hl, bc
	ld a, [hl]  ; a contains mon id. overshoots by 1 if mew, causing mew to be loaded
	dec a
	ld [wCurrentCatchEmMon], a ;stores 1 less than ID
	ld a, [wCurrentCatchEmMon] ;wow gamefreak
	ld c, a
	ld b, $0
	ld hl, CatchemMonIds ; fetch the mon's catchem id
	add hl, bc
	ld c, [hl]
	ld h, b
	ld l, c
	add hl, bc
	add hl, bc  ; multiply the catchem mod id by 3, add it to pointer to ???
	ld bc, CatchSpriteFrameDurations ;mystery data, seems pokedex related too
	add hl, bc
	ld a, [hli]
	ld [wCurrentCatchMonIdleFrame1Duration], a
	ld [wLoopsUntilNextCatchSpriteAnimationChange], a
	ld a, [hli]
	ld [wCurrentCatchMonIdleFrame2Duration], a
	ld a, [hli]
	ld [wCurrentCatchMonHitFrameDuration], a ;load the 3 bytes into ????
	ld hl, wBillboardTilesIlluminationStates
	ld a, [wNumberOfCatchModeTilesFlipped]
	ld c, a
	and a
	ld b, $18
	jr z, .asm_100c7 ;if tiles flipped = 0, jump with b = 24 (2 seperate loops?)
.asm_100ba
	ld a, $1
	ld [hli], a ;load 1 then 0 into data from wNumberOfCatchModeTilesFlipped C times, where C is the contents of wNumberOfCatchModeTilesFlipped
	xor a
	ld [hli], a
	dec b
	dec c
	jr nz, .asm_100ba
	ld a, b ;load 24 - times looped into a, if 0: skip
	and a
	jr z, .asm_100ce
.asm_100c7 ;loop 0 then 1 into the rest of the data from wNumberOfCatchModeTilesFlipped
	xor a
	ld [hli], a
	inc a
	ld [hli], a
	dec b
	jr nz, .asm_100c7
.asm_100ce
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	sla c
	rl b
	ld hl, CatchEmTimerData ;contains how long each mon stays on screen, all are 2 minutes by default
	add hl, bc
	ld a, [hli]
	ld c, a
	ld a, [hl]
	ld b, a ;bc = timer legnth. b = secons c = minutes
	callba StartTimer
	callba InitBallSaverForCatchEmMode
	call Func_10696
	call Func_3579
	ld a, [wCurrentStage]
	bit 0, a
	jr z, .asm_1011d
	ld a, BANK(StageRedFieldBottomBaseGameBoyColorGfx)
	ld hl, StageRedFieldBottomBaseGameBoyColorGfx + $300
	ld de, vTilesSH tile $2e
	ld bc, $0020
	call LoadOrCopyVRAMData
	ld a, $0
	ld hl, CatchBarTiles
	deCoord 6, 8, vBGMap
	ld bc, (CatchBarTilesEnd - CatchBarTiles)
	call LoadOrCopyVRAMData
.asm_1011d
	call SetPokemonSeenFlag
	ld a, [wCurrentStage]
	rst JumpTable  ; calls JumpToFuncInTable
StartCatchEmModeCallTable: ; 0x10124
	dw StartCatchEmMode_RedField      ; STAGE_RED_FIELD_TOP
	dw StartCatchEmMode_RedField      ; STAGE_RED_FIELD_BOTTOM
	dw DoNothing_1098a
	dw DoNothing_1098a
	dw StartCatchEmMode_BlueField      ; STAGE_BLUE_FIELD_TOP
	dw StartCatchEmMode_BlueField      ; STAGE_BLUE_FIELD_BOTTOM

CheckForMew:
; Sets the encountered mon to Mew if the following conditions are met:
;   1. Random number in register a equals $f
;   2. The current map is Indigo Plateau (it does a roundabout way of checking this)
;   3. The right alley has been hit three times
;   4. The Mewtwo Bonus Stage completion counter equals 2.
	push af
	cp $f  ; random number equals $f (1 in 16)
	jr nz, .NotMew
	ld a, c
	cp (BlueStageIndigoPlateauWildMons - BlueStageWildMons) & $ff  ; check if low-byte of map mons offset is Indigo Plateau
	jr nz, .NotMew
	ld a, b
	cp (BlueStageIndigoPlateauWildMons - BlueStageWildMons) >> 8  ; check if high-byte of map mons offset is Indigo Plateau
	jr nz, .NotMew
	ld a, [wRareMonsFlag]
	cp $8
	jr nz, .NotMew
	ld a, [wNumMewtwoBonusCompletions]
	cp NUM_MEWTWO_COMPLETIONS_FOR_MEW
	jr nz, .NotMew
	pop af
	xor a
	ld [wNumMewtwoBonusCompletions], a
	ld a, $10
	ret

.NotMew
	pop af
	ret

ConcludeCatchEmMode: ; 0x10157
	xor a
	ld [wInSpecialMode], a
	ld [wWildMonIsHittable], a
	ld [wd5c6], a
	ld [wNumberOfCatchModeTilesFlipped], a
	ld [wNumMonHits], a
	call ClearWildMonCollisionMask
	callba StopTimer
	ld a, [wCurrentStage]
	rst JumpTable  ; calls JumpToFuncInTable
ConcludeCatchEmModeCallTable: ; 0x10178
	dw ConcludeCatchEmMode_RedField      ; STAGE_RED_FIELD_TOP
	dw ConcludeCatchEmMode_RedField      ; STAGE_RED_FIELD_BOTTOM
	dw DoNothing_1098b
	dw DoNothing_1098b
	dw ConcludeCatchEmMode_BlueField      ; STAGE_BLUE_FIELD_TOP
	dw ConcludeCatchEmMode_BlueField      ; STAGE_BLUE_FIELD_BOTTOM

UpdateBillboardPicIllumination: ; 0x10184
; Queues graphics loads for each of the 24 billboard pic tiles whose illumination state has
; changed since the last call. The queued chunks are built in RAM.
	ld a, [wCurrentStage]
	bit 0, a
	ret z  ; skip if this is the top half of the field
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	sla c
	rl b
	add c
	ld c, a
	jr nc, .NoOverflow
	inc b
.NoOverflow
	; bc = wCurrentCatchEmMon * 3
	ld hl, MonBillboardPicPointers
	add hl, bc
	ld a, [hli]
	ldh [hBillboardPicPointer], a ;load 3 byte billboard pointer into Hram
	ld a, [hli]
	ldh [hBillboardPicPointer + 1], a
	ld a, [hl]
	ldh [hBillboardPicBank], a
	ld hl, MonBillboardPaletteMapPointers ;and the PAL pointers
	add hl, bc
	ld a, [hli]
	ldh [hBillboardPaletteMapPointer], a
	ld a, [hli]
	ldh [hBillboardPaletteMapPointer + 1], a
	ld a, [hli]
	ldh [hBillboardPaletteMapBank], a
	ld de, wQueuedBillboardPicChunks
	ld hl, wBillboardTilesIlluminationStates
	ld c, $0
.Loop24Times
	ld a, [hli]
	cp [hl]
	ld [hli], a
	jr z, .NextLoop ; skip the tile if its illumination state didn't change
	ld b, a
	call nz, QueueBillboardPicTile
	ldh a, [hGameBoyColorFlag]
	and a
	jr z, .NextLoop ;skip if DMG
	ld a, [wCurrentStage]
	bit 0, a
	ld a, b
	call nz, QueueBillboardPicTileAttribute
.NextLoop
	inc c
	ld a, c
	cp 24
	jr nz, .Loop24Times
	ret

QueueBillboardPicTile: ; 0x101d9
; Builds and queues a chunk for a single tile of the billboard pic.
; input:   a = illumination state of the tile ($1 = lit, $0 = dark)
;          c = index of the tile in wBillboardTilesIlluminationStates
;         de = pointer to the RAM buffer to build the chunk in
; output: de = pointer to the next free byte in the RAM buffer
	push bc
	push hl
	push de
	push af
	ld a, $10
	ld [de], a ; cost
	inc de
	ld a, $1
	ld [de], a ; number of tiles
	inc de
	ld b, $0
	ld hl, BillboardPicTileRevealOrder
	add hl, bc
	ld c, [hl] ; c = position of the tile in the pic
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b ; bc = offset of the tile's graphics
	ld hl, vTilesSH tile $10
	add hl, bc
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	inc de
	ldh a, [hBillboardPicPointer]
	ld l, a
	ldh a, [hBillboardPicPointer + 1]
	ld h, a
	add hl, bc
	pop af
	and a
	jr nz, .gotSource
	; the tile is dark, so use the silhouette
	ld bc, $0180
	add hl, bc
.gotSource
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	inc de
	ldh a, [hBillboardPicBank]
	ld [de], a
	inc de
	ld a, $0
	ld [de], a ; terminator
	inc de
	pop bc ; bc = pointer to the start of the chunk
	push de
	xor a
	ld de, LoadQueuedTiles
	call QueueGraphicsToLoadWithFunc
	pop de
	pop hl
	pop bc
	ret

QueueBillboardPicTileAttribute: ; 0x10230
; Builds and queues a chunk for a single tile of the billboard pic.
; A lit tile uses its attribute from the mon's palette map, and a dark tile uses BG palette 5.
; input:   a = illumination state of the tile ($1 = lit, $0 = dark)
;          c = index of the tile in wBillboardTilesIlluminationStates
;         de = pointer to the RAM buffer to build the chunk in
; output: de = pointer to the next free byte in the RAM buffer
	push bc
	push hl
	push de
	push af
	ld a, $1
	ld [de], a ; cost
	inc de
	ld [de], a ; number of attributes
	inc de
	ld b, $0
	ld hl, BillboardPicTileRevealOrder
	add hl, bc
	ld c, [hl] ; c = position of the tile in the pic
	sla c
	ld hl, BillboardPicTilemapAddresses
	add hl, bc
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	inc de
	srl c
	ldh a, [hBillboardPaletteMapPointer]
	ld l, a
	ldh a, [hBillboardPaletteMapPointer + 1]
	ld h, a
	add hl, bc
	pop af
	and a
	ldh a, [hBillboardPaletteMapBank]
	call ReadByteFromBank
	jr nz, .gotAttribute
	ld a, $5 ; the tile is dark
.gotAttribute
	ld [de], a
	inc de
	ld a, $0
	ld [de], a ; terminator
	inc de
	pop bc ; bc = pointer to the start of the chunk
	push de
	xor a
	ld de, LoadQueuedCgbAttributes
	call QueueGraphicsToLoadWithFunc
	pop de
	pop hl
	pop bc
	ret

BillboardPicTilemapAddresses: ; 0x10274
	dw vBGMap + $87
	dw vBGMap + $88
	dw vBGMap + $89
	dw vBGMap + $8a
	dw vBGMap + $8b
	dw vBGMap + $8c
	dw vBGMap + $a7
	dw vBGMap + $a8
	dw vBGMap + $a9
	dw vBGMap + $aa
	dw vBGMap + $ab
	dw vBGMap + $ac
	dw vBGMap + $c7
	dw vBGMap + $c8
	dw vBGMap + $c9
	dw vBGMap + $ca
	dw vBGMap + $cb
	dw vBGMap + $cc
	dw vBGMap + $e7
	dw vBGMap + $e8
	dw vBGMap + $e9
	dw vBGMap + $ea
	dw vBGMap + $eb
	dw vBGMap + $ec

BillboardPicTileRevealOrder: ; 0x102a4
; Each row below is a 2x2 block of tiles, which is what a single Voltorb or Shellder hit lights up.
	db  0,  7,  6,  1
	db 14, 21, 20, 15
	db  4, 11, 10,  5
	db 12, 19, 18, 13
	db  2,  9,  8,  3
	db 16, 23, 22, 17

QueueMonBillboardPalettes: ; 0x102bc
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	sla c
	rl b
	add c
	ld c, a
	jr nc, .asm_102cb
	inc b
.asm_102cb
	ld hl, MonBillboardPalettePointers
	add hl, bc
	ld a, [hli]
	ldh [hBillboardPicPointer], a
	ld a, [hli]
	ldh [hBillboardPicPointer + 1], a
	ld a, [hl]
	ldh [hBillboardPicBank], a
	ld de, wQueuedMonPalettesChunk
	ld a, $10
	ld [de], a
	inc de
	ld a, $8
	ld [de], a
	inc de
	ld a, $30
	ld [de], a
	inc de
	ldh a, [hBillboardPicPointer]
	ld [de], a
	inc de
	ldh a, [hBillboardPicPointer + 1]
	ld [de], a
	inc de
	ldh a, [hBillboardPicBank]
	ld [de], a
	inc de
	ld a, $0
	ld [de], a
	xor a
	ld bc, wQueuedMonPalettesChunk
	ld de, LoadQueuedPalettes
	call QueueGraphicsToLoadWithFunc
	ret

QueueMonAnimatedPalettes: ; 0x10301
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	sla c
	rl b
	add c
	ld c, a
	jr nc, .asm_10310
	inc b
.asm_10310
	ld hl, MonAnimatedPalettePointers
	add hl, bc
	ld a, [hli]
	ldh [hBillboardPicPointer], a
	ld a, [hli]
	ldh [hBillboardPicPointer + 1], a
	ld a, [hl]
	ldh [hBillboardPicBank], a
	ld de, wQueuedMonPalettesChunk
	ld a, $10
	ld [de], a
	inc de
	ld a, $4
	ld [de], a
	inc de
	ld a, $58
	ld [de], a
	inc de
	ldh a, [hBillboardPicPointer]
	ld [de], a
	inc de
	ldh a, [hBillboardPicPointer + 1]
	ld [de], a
	inc de
	ldh a, [hBillboardPicBank]
	ld [de], a
	inc de
	ld a, $4
	ld [de], a
	inc de
	ld a, $68
	ld [de], a
	inc de
	ldh a, [hBillboardPicPointer]
	ld l, a
	ldh a, [hBillboardPicPointer + 1]
	ld h, a
	ld bc, $0008
	add hl, bc
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	inc de
	ldh a, [hBillboardPicBank]
	ld [de], a
	inc de
	ld a, $0
	ld [de], a
	xor a
	ld bc, wQueuedMonPalettesChunk
	ld de, LoadQueuedPalettes
	call QueueGraphicsToLoadWithFunc
	ret

QueueMonAnimatedPic: ; 0x10362
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	sla c
	rl b
	add c
	ld c, a
	jr nc, .loadPointer
	inc b
.loadPointer
	ld hl, MonAnimatedPicPointers
	add hl, bc
	ld a, [hli]
	ldh [hBillboardPicPointer], a
	ld a, [hli]
	ldh [hBillboardPicPointer + 1], a
	ld a, [hl]
	ldh [hBillboardPicBank], a
	ld de, wQueuedMonAnimatedPicChunks
	ld bc, 0
.loop
	call QueueMonAnimatedPicChunk
	inc c
	ld a, c
	cp 13
	jr nz, .loop
	ret

QueueMonAnimatedPicChunk: ; 0x1038e
; Builds and queues a chunk for one piece of the current mon's animated pic.
; input:   c = index of the entry in MonAnimatedPicChunks
;         de = pointer to the RAM buffer to build the chunk in
; output: de = pointer to the next free byte in the RAM buffer
	push bc
	push de
	ld a, c
	sla a
	add c
	ld c, a
	sla c
	ld hl, MonAnimatedPicChunks
	add hl, bc
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hli]
	ld [de], a
	inc de
	ldh a, [hBillboardPicPointer]
	add [hl]
	ld [de], a
	inc hl
	inc de
	ldh a, [hBillboardPicPointer + 1]
	adc [hl]
	ld [de], a
	inc de
	ldh a, [hBillboardPicBank]
	ld [de], a
	inc de
	ld a, $0
	ld [de], a
	inc de
	pop bc
	push de
	xor a
	ld de, LoadQueuedTiles
	call QueueGraphicsToLoadWithFunc
	pop de
	pop bc
	ret

MonAnimatedPicChunks: ; 0x103c6
; Templates for the chunks that load a mon's animated pic. See QueueMonAnimatedPicChunk.
; Each entry is 6 bytes:
;        db cost, numTiles
;        dw destination
;        dw offset into the mon's animated pic
	db $40, $04
	dw vTilesSH tile $10
	dw $0000

	db $40, $04
	dw vTilesSH tile $14
	dw $0040

	db $40, $04
	dw vTilesSH tile $18
	dw $0080

	db $40, $04
	dw vTilesSH tile $1c
	dw $00c0

	db $40, $04
	dw vTilesSH tile $20
	dw $0100

	db $40, $04
	dw vTilesSH tile $24
	dw $0140

	db $20, $02
	dw vTilesSH tile $28
	dw $0180

	db $20, $02
	dw vTilesOB tile $1a
	dw $01a0

	db $40, $04
	dw vTilesOB tile $1c
	dw $01c0

	db $40, $04
	dw vTilesOB tile $20
	dw $0200

	db $40, $04
	dw vTilesOB tile $24
	dw $0240

	db $40, $04
	dw vTilesOB tile $28
	dw $0280

	db $40, $04
	dw vTilesOB tile $2c
	dw $02c0

QueueBillboardClearedTilemap: ; 0x10414
	ld a, BANK(TileData_Billboard_Cleared)
	ld bc, TileData_Billboard_Cleared
	ld de, FillQueuedTileIds
	call QueueGraphicsToLoadWithFunc
	ret

TileData_Billboard_Cleared: ; 0x10420
	db $18 ; total number of tiles
	db $06 ; number of tiles
	dw vBGMap + $87 ; destination
	db $80 ; fill value
	db $06
	dw vBGMap + $a7
	db $80
	db $06
	dw vBGMap + $c7
	db $80
	db $06
	dw vBGMap + $e7
	db $80
	db $00 ; terminator

QueueBillboardTilemap: ; 0x10432
	ld a, BANK(TileData_Billboard_Normal)
	ld bc, TileData_Billboard_Normal
	ld de, LoadQueuedTileIds
	call QueueGraphicsToLoadWithFunc
	ret

TileData_Billboard_Normal: ; 0x1043e
	db $18 ; total number of tiles
	db $06 ; number of tiles
	dw vBGMap + $87 ; destination
	db $90, $91, $92, $93, $94, $95 ; data
	db $06
	dw vBGMap + $a7
	db $96, $97, $98, $99, $9a, $9b
	db $06
	dw vBGMap + $c7
	db $9c, $9d, $9e, $9f, $a0, $a1
	db $06
	dw vBGMap + $e7
	db $a2, $a3, $a4, $a5, $a6, $a7
	db $00

LoadWildMonCollisionMask: ; 0x10464
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	sla c
	rl b
	add c
	ld c, a
	jr nc, .noCarry
	inc b
.noCarry
	ld hl, MonAnimatedCollisionMaskPointers
	add hl, bc
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hl]
	ld h, b
	ld l, c
	ld de, wMonAnimatedCollisionMask
	ld bc, $0080
	call FarCopyData
	ret

ClearWildMonCollisionMask: ; 0x10488
	xor a
	ld hl, wMonAnimatedCollisionMask
	ld b, $20
.asm_1048e
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	dec b
	jr nz, .asm_1048e
	ret

BallCaptureInit: ; 0x10496
	xor a
	ld [wd5c6], a
	ld a, BANK(BallCaptureSmoke2Gfx)
	ld hl, BallCaptureSmoke2Gfx
	ld de, vTilesOB tile $7e
	ld bc, $0020
	call LoadVRAMData
	ld a, BANK(BallCaptureSmokeGfx)
	ld hl, BallCaptureSmokeGfx
	ld de, vTilesSH tile $10
	ld bc, $0180
	call LoadVRAMData
	call LoadShakeBallGfx
	ld hl, BallCaptureAnimationData
	ld de, wBallCaptureAnimation
	call InitAnimation
	ld a, $1
	ld [wCapturingMon], a
	xor a
	ld [wBallXVelocity], a
	ld [wBallXVelocity + 1], a
	ld [wBallYVelocity], a
	ld [wBallYVelocity + 1], a
	xor a
	ld [wPinballIsVisible], a
	ld [wEnableBallGravityAndTilt], a
	lb de, $00, $0b
	call PlaySoundEffect
	ret

LoadShakeBallGfx: ; 0x104e2
; Loads the graphics for the ball shaking after a pokemon is caught.
	ld a, [wBallType]
	cp GREAT_BALL
	jr nc, .notPokeball
	ld a, Bank(PinballPokeballShakeGfx)
	ld hl, PinballPokeballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call LoadVRAMData
	ret

.notPokeball
	cp ULTRA_BALL
	jr nc, .notGreatball
	ld a, Bank(PinballGreatballShakeGfx)
	ld hl, PinballGreatballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call LoadVRAMData
	ret

.notGreatball
	cp MASTER_BALL
	jr nc, .notUltraBall
	ld a, Bank(PinballUltraballShakeGfx)
	ld hl, PinballUltraballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call LoadVRAMData
	ret

.notUltraBall
	ld a, Bank(PinballMasterballShakeGfx)
	ld hl, PinballMasterballShakeGfx
	ld de, vTilesOB tile $38
	ld bc, $0040
	call LoadVRAMData
	ret

CapturePokemonAnimation: ; 0x1052d
	ld a, [wBallCaptureAnimationFrame]
	cp $c
	jr nz, .asm_10541
	ld a, [wBallCaptureAnimationFrameCounter]
	cp $1
	jr nz, .asm_10541
	lb de, $00, $41
	call PlaySoundEffect
.asm_10541
	ld hl, BallCaptureAnimationData
	ld de, wBallCaptureAnimation
	call UpdateAnimation
	ld a, [wBallCaptureAnimationIndex]
	cp $1
	jr nz, .asm_1055d
	ld a, [wBallCaptureAnimationFrameCounter]
	cp $1
	jr nz, .asm_1055d
	xor a
	ld [wWildMonIsHittable], a
	ret

.asm_1055d
	ld a, [wBallCaptureAnimationIndex]
	cp $15
	ret nz
	ld a, [wBallCaptureAnimationFrameCounter]
	cp $1
	ret nz
	call MainLoopUntilTextIsClear
	ld de, MUSIC_NOTHING
	call PlaySong
	rst AdvanceFrame
	lb de, $23, $29
	call PlaySoundEffect
	call ShowJackpotText
	call MainLoopUntilTextIsClear
	ld a, [wNumPartyMons]
	and a
	call z, Func_10848
	ld a, $50
	ld [wBallXPos + 1], a
	ld a, $40
	ld [wBallYPos + 1], a
	ld a, $80
	ld [wBallXVelocity], a
	xor a
	ld [wBallXPos], a
	ld [wBallYPos], a
	ld [wCapturingMon], a
	ld a, $1
	ld [wPinballIsVisible], a
	ld [wEnableBallGravityAndTilt], a
	callba RestoreBallSaverAfterCatchEmMode
	call ConcludeCatchEmMode
	ld de, MUSIC_BLUE_FIELD ; This is either MUSIC_BLUE_FIELD or MUSIC_RED_FIELD, they just happen to be the same song id in their respective audio Banks.
	call PlaySong
	ld hl, wNumPokemonCaughtInBallBonus
	call Increment_Max100
	jr nc, .notMaxed
	ld c, 10
	call Modulo_C
	callba z, AddExtraBall ; increments bonus multiplier every 10 pokemon caught
.notMaxed
	call SetPokemonOwnedFlag
	ld a, [wPreviousNumPokeballs]
	cp 3
	ret z
	inc a
	ld [wNumPokeballs], a
	ld a, $80
	ld [wPokeballBlinkingCounter], a
	ret

BallCaptureAnimationData: ; 0x105e4
; Each entry is [sprite id][duration]
	db $05, BALLCAPTURESPRITE_0
	db $05, BALLCAPTURESPRITE_1
	db $05, BALLCAPTURESPRITE_2
	db $04, BALLCAPTURESPRITE_3
	db $06, BALLCAPTURESPRITE_4
	db $08, BALLCAPTURESPRITE_5
	db $07, BALLCAPTURESPRITE_6
	db $05, BALLCAPTURESPRITE_7
	db $04, BALLCAPTURESPRITE_8
	db $04, BALLCAPTURESPRITE_9
	db $04, BALLCAPTURESPRITE_10
	db $04, BALLCAPTURESPRITE_11
	db $24, BALLCAPTURESPRITE_10
	db $09, BALLCAPTURESPRITE_12
	db $09, BALLCAPTURESPRITE_10
	db $09, BALLCAPTURESPRITE_12
	db $27, BALLCAPTURESPRITE_10
	db $09, BALLCAPTURESPRITE_12
	db $09, BALLCAPTURESPRITE_10
	db $09, BALLCAPTURESPRITE_12
	db $24, BALLCAPTURESPRITE_10
	db $01, BALLCAPTURESPRITE_10
	db $00  ; terminator

QueueCatchTextGfx: ; 0x10611
; Queues the two tiles of the "CATCH!" text that light up for the given hit on the mon.
; The first hit loads "CA", the second "TC", and the third "H!".
; input:  a = number of times the mon has been hit
	and a
	ret z
	dec a
	sla a
	ld c, a
	ld b, $0
	ld hl, CatchTextTileDataPointers
	add hl, bc
	ld a, [hli]
	ld c, a
	ld a, [hl]
	ld b, a
	ld a, BANK(CatchTextTileDataPointers)
	ld de, LoadQueuedTiles
	call QueueGraphicsToLoadWithFunc
	ret

CatchTextTileDataPointers:
	dw CatchTextTileData1
	dw CatchTextTileData2
	dw CatchTextTileData3

CatchTextTileData1:
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $2e
	dw CatchTextGfx + $00
	db BANK(CatchTextGfx)
	db $00

CatchTextTileData2:
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $30
	dw CatchTextGfx + $20
	db BANK(CatchTextGfx)
	db $00

CatchTextTileData3:
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $32
	dw CatchTextGfx + $40
	db BANK(CatchTextGfx)
	db $00

Func_10648: ; 0x10648
	call UpdateBillboardPicIllumination
	ld a, [wd54e]
	dec a
	ld [wd54e], a
	jr nz, .asm_10677
	ld a, $14
	ld [wd54e], a
	ld hl, wBillboardTilesIlluminationStates
	ld b, $18
.asm_1065e
	ld a, [wd54f]
	and $1
	ld [hli], a
	xor $1
	ld [hli], a
	dec b
	jr nz, .asm_1065e
	ld a, [wd54f]
	dec a
	ld [wd54f], a
	jr nz, .asm_10677
	ld hl, wSpecialModeState
	inc [hl]
.asm_10677
	ret

ShowAnimatedWildMon: ; 0x10678
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	ld hl, MonAnimatedSpriteTypes
	add hl, bc
	ld a, [hl]
	ld [wCurrentAnimatedMonSpriteType], a
	ld [wCurrentAnimatedMonSpriteFrame], a
	ld a, $1
	ld [wWildMonIsHittable], a
	xor a
	ld [wBallHitWildMon], a
	ld [wNumMonHits], a
	ret

Func_10696: ; 0x10696
	call FillBottomMessageBufferWithBlackTile
	call EnableBottomText
	ld hl, wScrollingText1
	ld de, LetsGetPokemonText
	call LoadScrollingText
	ret

Func_106a6: ; 0x106a6
	call FillBottomMessageBufferWithBlackTile
	call EnableBottomText
	ld hl, wScrollingText1
	ld de, PokemonRanAwayText
	call LoadScrollingText
	ret

ShowCapturedPokemonText: ; 0x106b6
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b
	sla c
	rl b  ; bc was just multiplied by 16
	ld hl, PokemonNames + 1
	add hl, bc
	ld de, YouGotAnText ; "You got an"
	ld bc, Data_2a91
	ld a, [hl]
	; check if mon's name starts with a vowel, so it can print "an", instead of "a"
	cp 'A'
	jr z, .asm_106f1
	cp 'I'
	jr z, .asm_106f1
	cp 'U'
	jr z, .asm_106f1
	cp 'E'
	jr z, .asm_106f1
	cp 'O'
	jr z, .asm_106f1
	ld de, YouGotAText ; "You got a"
	ld bc, Data_2a79
.asm_106f1
	push hl
	push bc
	push de
	call FillBottomMessageBufferWithBlackTile
	call EnableBottomText
	ld hl, wScrollingText1
	pop de
	call LoadScrollingText
	ld hl, wScrollingText2
	pop de
	call LoadScrollingText
	pop hl
	ld de, wBottomMessageText + $20
	ld b, $0  ; count the number of letters in mon's name in register b
.readLetter
	ld a, [hli]
	and a
	jr z, .endOfName
	ld [de], a
	inc de
	inc b
	jr .readLetter

.endOfName
	ld a, $20
	ld [de], a
	inc de
	xor a
	ld [de], a
	ld a, [wScrollingText2ScrollStepsRemaining]
	add b
	ld [wScrollingText2ScrollStepsRemaining], a
	ld a, $14
	sub b
	srl a
	ld b, a
	ld a, [wScrollingText2StopOffset]
	add b
	ld [wScrollingText2StopOffset], a
	ret

PlayCatchemPokemonCry: ; 0x10732
	ld a, [wCurrentCatchEmMon]
	inc a
	ld e, a
	ld d, $0
	call PlayCry
	ret

AddCaughtPokemonToParty: ; 0x1073d
	ld a, [wNumPartyMons]
	ld c, a
	ld b, $0
	ld hl, wPartyMons
	add hl, bc
	ld a, [wCurrentCatchEmMon]
	ld [hl], a
	ld a, [wNumPartyMons]
	inc a
	ld [wNumPartyMons], a
	ret

SetPokemonSeenFlag: ; 0x10753
	ld a, [wSpecialMode]
	and a
	ld a, [wCurrentCatchEmMon]
	jr z, .asm_10766
	ld a, [wCurrentEvolutionMon]
	cp $ff
	jr nz, .asm_10766
	ld a, [wCurrentCatchEmMon]
.asm_10766
	ld c, a
	ld b, $0
	ld hl, wPokedexFlags
	add hl, bc
	set BIT_POKEDEX_MON_SEEN, [hl]
	ld hl, wPokedexFlags
	ld de, sPokedexFlags
	ld bc, $0098
	call SaveData
	ret

SetPokemonOwnedFlag: ; 0x1077c
	ld a, [wSpecialMode]
	and a
	ld a, [wCurrentCatchEmMon]
	jr z, .asm_1078f
	ld a, [wCurrentEvolutionMon]
	cp $ff
	jr nz, .asm_1078f
	ld a, [wCurrentCatchEmMon]
.asm_1078f
	ld c, a
	ld b, $0
	ld hl, wPokedexFlags
	add hl, bc
	set BIT_POKEDEX_MON_CAUGHT, [hl]
	ld hl, wPokedexFlags
	ld de, sPokedexFlags
	ld bc, $0098
	call SaveData
	ret

ResetIndicatorStates: ; 0x107a5
	xor a
	ld hl, wIndicatorStates
	ld b, $13
.loop
	ld [hli], a
	dec b
	jr nz, .loop
	ret

CloseSlotCave_: ; 0x107b0
	xor a
	ld [wSlotIsOpen], a
	ld [wIndicatorStates + 4], a
	callba QueueSlotCaveCoverGraphics_RedField
	ret

OpenSlotCave: ; 0x107c2
	ld a, $1e
	ld [wFramesUntilSlotCaveOpens], a
	ret

SetLeftAndRightAlleyArrowIndicatorStates_RedField: ; 0x107c8
	ld a, [wRightAlleyCount]
	cp $3
	jr z, .asm_107d1
	set 7, a
.asm_107d1
	ld [wIndicatorStates + 1], a
	ld a, [wRightAlleyCount]
	cp $2
	jr c, .asm_107e0
	ld a, $80
	ld [wIndicatorStates + 3], a
.asm_107e0
	ld a, [wLeftAlleyCount]
	set 7, a
	ld [wIndicatorStates], a
	ret

Func_107e9: ; 0x107e9
	ld a, [wLeftAlleyCount]
	cp $3
	ld a, $4
	jr nz, .asm_107f4
	ld a, $6
.asm_107f4
	ld [wRedStageStructureBackup], a
	ret

PlayLowTimeSfx: ; 0x107f8
	ld a, [wTimerFrames]
	and a
	ret nz
	ld a, [wTimerMinutes]
	and a
	ret nz
	ld a, [wTimerSeconds]
	cp 32
	jr nz, .Not32Seconds
	lb de, $07, $49
	call PlaySoundEffect
	ret

.Not32Seconds
	cp 16
	jr nz, .Not16Seconds
	lb de, $0a, $4a
	call PlaySoundEffect
	ret

.Not16Seconds
	cp 5
	ret nz
	lb de, $0d, $4b
	call PlaySoundEffect
	ret

ShowJackpotText: ; 0x10825
	call RetrieveJackpot ;retreive somethign score related, put it on the stack
	push bc ;store data on stack to bge read in by LoadScoreTextFromStack
	push de
	call AddBCDEToCurBufferValue
	call FillBottomMessageBufferWithBlackTile
	call EnableBottomText
	ld hl, wStationaryText2
	ld de, CatchModeJackpotScoreStationaryTextHeader
	call LoadScoreTextFromStack
	pop de
	pop bc
	ld hl, wStationaryText1
	ld de, JackpotText
	call LoadStationaryTextAndHeader
	ret

Func_10848: ; 0x10848
	ld bc, OneHundredMillionPoints
	callba AddBigBCD6FromQueue
	call FillBottomMessageBufferWithBlackTile
	call EnableBottomText
	ld hl, wScrollingText2
	ld de, OneBillionText
	call LoadScrollingText
	ld hl, wScrollingText1
	ld de, PokemonCaughtSpecialBonusText
	call LoadScrollingText
	call MainLoopUntilTextIsClear
	ret

StartCatchEmMode_RedField: ; 0x10871
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	ld hl, CatchemMonIds
	add hl, bc
	ld a, [hl]
	ld c, a
	ld b, $0
	ld l, c
	ld h, b
	sla l
	rl h
	sla l
	rl h
	sla l
	rl h
	sla l
	rl h
	add hl, bc
	add hl, bc
	add hl, bc
	ld c, l
	ld b, h
	ld hl, CatchEmModeInitialIndicatorStates
	add hl, bc
	ld de, wIndicatorStates
	ld b, $13  ; number of indicators
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	xor a
	ld [wRightAlleyCount], a
	call CloseSlotCave_
	ld a, $4
	ld [wRedStageStructureBackup], a
	ld de, MUSIC_CATCH_EM_BLUE ; This is either MUSIC_CATCH_EM_BLUE or MUSIC_CATCH_EM_RED. They happen to have the same id in their respective audio Banks.
	call PlaySong
	ld a, [wCurrentStage]
	bit 0, a
	jr nz, .asm_108d3
	callba LoadStageCollisionAttributes
	callba QueueFieldStructureGraphics_RedField
	ret

.asm_108d3
	callba ClearAllRedIndicators
	callba UpdateBillboardPicIllumination
	ldh a, [hGameBoyColorFlag]
	and a
	callba nz, QueueMonBillboardPalettes
	ret

ConcludeCatchEmMode_RedField: ; 0x108f5
	call ResetIndicatorStates
	call OpenSlotCave
	call SetLeftAndRightAlleyArrowIndicatorStates_RedField
	call Func_107e9
	ld a, [wCurrentStage]
	bit 0, a
	ret z
	callba ClearAllRedIndicators
	call QueueBillboardTilemap
	callba QueueMapBillboardTileData
	ld a, Bank(StageSharedBonusSlotGlowGfx)
	ld hl, StageSharedBonusSlotGlowGfx
	ld de, vTilesOB tile $1a
	ld bc, $0160
	call LoadVRAMData
	ld a, BANK(StageSharedBonusSlotGlow2Gfx)
	ld hl, StageSharedBonusSlotGlow2Gfx
	ld de, vTilesOB tile $38
	ld bc, $0020
	call LoadVRAMData
	ld hl, BlankSaverSpaceTileDataRedField
	ld a, BANK(BlankSaverSpaceTileDataRedField)
	call QueueGraphicsToLoad
	ld a, [wPreviousNumPokeballs]
	callba QueuePokeballsGraphics_RedField
	ld hl, CaughtPokeballTileDataPointers
	ld a, BANK(CaughtPokeballTileDataPointers)
	call QueueGraphicsToLoad
	ret

BlankSaverSpaceTileDataRedField:
	db 3
	dw BlankSaverSpaceTileDataRedField1
	dw BlankSaverSpaceTileDataRedField2
	dw BlankSaverSpaceTileDataRedField3

BlankSaverSpaceTileDataRedField1:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $2e
	dw StageRedFieldBottomBaseGameBoyColorGfx + $2e0
	db Bank(StageRedFieldBottomBaseGameBoyColorGfx)
	db $00

BlankSaverSpaceTileDataRedField2:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $30
	dw StageRedFieldBottomBaseGameBoyColorGfx + $300
	db Bank(StageRedFieldBottomBaseGameBoyColorGfx)
	db $00

BlankSaverSpaceTileDataRedField3:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $32
	dw StageRedFieldBottomBaseGameBoyColorGfx + $320
	db Bank(StageRedFieldBottomBaseGameBoyColorGfx)
	db $00

CaughtPokeballTileDataPointers:
	db 1
	dw CaughtPokeballTileData

CaughtPokeballTileData:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $2e
	dw CaughtPokeballGfx
	db Bank(CaughtPokeballGfx)
	db $00

DoNothing_1098a: ; 0x1098a
	ret

DoNothing_1098b: ; 0x1098b
	ret

StartCatchEmMode_BlueField: ; 0x1098c
	ld a, [wCurrentCatchEmMon]
	ld c, a
	ld b, $0
	ld hl, CatchemMonIds
	add hl, bc
	ld a, [hl]
	ld c, a
	ld b, $0
	ld l, c
	ld h, b
	sla l
	rl h
	sla l
	rl h
	sla l
	rl h
	sla l
	rl h
	add hl, bc
	add hl, bc
	add hl, bc
	ld c, l
	ld b, h
	ld hl, CatchEmModeInitialIndicatorStates
	add hl, bc
	ld de, wIndicatorStates
	ld b, $13  ; number of indicators
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	xor a
	ld [wRightAlleyCount], a
	callba CloseSlotCave
	ld de, MUSIC_CATCH_EM_BLUE ; This is either MUSIC_CATCH_EM_BLUE or MUSIC_CATCH_EM_RED. They happen to have the same id in their respective audio
	call PlaySong
	ld a, [wCurrentStage]
	bit 0, a
	ret z
	callba Func_1c2cb
	callba UpdateBillboardPicIllumination
	ldh a, [hGameBoyColorFlag]
	and a
	callba nz, QueueMonBillboardPalettes
	ret

ConcludeCatchEmMode_BlueField: ; 0x109fc
	call ResetIndicatorStates
	call OpenSlotCave
	callba SetLeftAndRightAlleyArrowIndicatorStates_BlueField
	ld a, [wCurrentStage]
	bit 0, a
	ret z
	callba Func_1c2cb
	call QueueBillboardTilemap
	callba QueueMapBillboardTileData
	ld a, BANK(StageSharedBonusSlotGlowGfx)
	ld hl, StageSharedBonusSlotGlowGfx
	ld de, vTilesOB tile $1a
	ld bc, $0160
	call LoadVRAMData
	ld a, BANK(StageSharedBonusSlotGlow2Gfx)
	ld hl, StageSharedBonusSlotGlow2Gfx
	ld de, vTilesOB tile $38
	ld bc, $0020
	call LoadVRAMData
	ld hl, BlankSaverSpaceTileDataBlueField
	ld a, BANK(BlankSaverSpaceTileDataBlueField)
	call QueueGraphicsToLoad
	ld a, [wPreviousNumPokeballs]
	callba QueuePokeballsGraphics_RedField
	ld hl, CaughtPokeballTileDataPointersBlueField
	ld a, BANK(CaughtPokeballTileDataPointersBlueField)
	call QueueGraphicsToLoad
	ret

BlankSaverSpaceTileDataBlueField:
	db 3
	dw BlankSaverSpaceTileDataBlueField1
	dw BlankSaverSpaceTileDataBlueField2
	dw BlankSaverSpaceTileDataBlueField3

BlankSaverSpaceTileDataBlueField1:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $2e
	dw StageBlueFieldBottomBaseGameBoyColorGfx + $2e0
	db Bank(StageBlueFieldBottomBaseGameBoyColorGfx)
	db $00

BlankSaverSpaceTileDataBlueField2:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $30
	dw StageBlueFieldBottomBaseGameBoyColorGfx + $300
	db Bank(StageBlueFieldBottomBaseGameBoyColorGfx)
	db $00

BlankSaverSpaceTileDataBlueField3:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $32
	dw StageBlueFieldBottomBaseGameBoyColorGfx + $320
	db Bank(StageBlueFieldBottomBaseGameBoyColorGfx)
	db $00

CaughtPokeballTileDataPointersBlueField:
	db 1
	dw CaughtPokeballTileDataBlueField

CaughtPokeballTileDataBlueField:
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $2e
	dw CaughtPokeballGfx
	db Bank(CaughtPokeballGfx)
	db $00
