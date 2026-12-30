_LoadStageDataMeowthBonus: ; 0x24128
	callba LoadBallGraphics
	call LoadFlippersPalette
	callba UpdateProgressBar_MeowthBonus
	call QueueGateGraphics_MeowthBonus
	callba LoadTimerGraphics
	ret
