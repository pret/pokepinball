_LoadStageDataGengarBonus: ; 0x1818b
	callba LoadBallGraphics
	call LoadFlippersPalette
	call QueueGravestoneGraphics
	ld a, [wLoadingSavedGame]
	callba LoadTimerGraphics
	and a
	ret z
	call QueueGateGraphics_GengarBonus
	call LoadGravestoneCollision
	ret
