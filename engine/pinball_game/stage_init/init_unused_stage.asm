Func_18000: ; 0x18000
; unused -- Stage init function for unused stage.
	ld hl, wRAM0Start
	ld bc, wGraphicsQueueBatchFlags - wRAM0Start
	call ClearData
	ld a, $1
	ldh [rVBK], a
	hlCoord 0, 0, vBGWin
	ld bc, $0400
	call ClearData
	xor a
	ldh [rVBK], a
	ld hl, wWhichVoltorb
	ld bc, $032e
	call ClearData
	xor a
	ld hl, wScore + $5
	ld [hld], a
	ld [hld], a
	ld [hld], a
	ld [hld], a
	ld [hld], a
	ld [hl], a
	ld [wNumPartyMons], a
	ld [wExtraBalls], a
	ld [wLostBall], a
	ld a, 1
	ld [wCurBallLife], a
	ld a, 3
	ld [wNumBallLives], a
	callba Start20SecondSaverTimer
	ret
