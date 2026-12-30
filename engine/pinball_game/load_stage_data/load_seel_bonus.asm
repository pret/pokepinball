_LoadStageDataSeelBonus: ; 0x25b97
	callba LoadBallGraphics
	call LoadFlippersPalette
	callba UpdateProgressBar_SeelBonus
	call QueueGateGraphics_SeelBonus
	callba LoadTimerGraphics
	ret
