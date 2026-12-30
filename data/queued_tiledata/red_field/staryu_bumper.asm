StaryuTileDataPointers_Top_GameBoy:
	dw StaryuTileData_Top_GameBoy_0
	dw StaryuTileData_Top_GameBoy_1
	dw StaryuTileData_Top_GameBoy_2
	dw StaryuTileData_Top_GameBoy_2

StaryuTileData_Top_GameBoy_0: ; 0x168a1
	db $03
	dw StaryuTileData_Top_GameBoy_0_1
	dw StaryuTileData_Top_GameBoy_0_2
	dw StaryuTileData_Top_GameBoy_0_3

StaryuTileData_Top_GameBoy_1: ; 0x168a8
	db $03
	dw StaryuTileData_Top_GameBoy_1_1
	dw StaryuTileData_Top_GameBoy_1_2
	dw StaryuTileData_Top_GameBoy_1_3

StaryuTileData_Top_GameBoy_2: ; 0x168af
	db $03
	dw StaryuTileData_Top_GameBoy_2_1
	dw StaryuTileData_Top_GameBoy_2_2
	dw StaryuTileData_Top_GameBoy_2_3

StaryuTileData_Top_GameBoy_0_1: ; 0x168b6
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesSH tile $50
	dw StageRedFieldTopBaseGameBoyGfx + $260
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00

StaryuTileData_Top_GameBoy_0_2: ; 0x168c0
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesSH tile $53
	dw StageRedFieldTopBaseGameBoyGfx + $290
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00

StaryuTileData_Top_GameBoy_0_3: ; 0x168ca
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesSH tile $56
	dw StageRedFieldTopBaseGameBoyGfx + $2c0
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00

StaryuTileData_Top_GameBoy_1_1: ; 0x168d4
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesSH tile $52
	dw StageRedFieldTopBaseGameBoyGfx + $280
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00

StaryuTileData_Top_GameBoy_1_2: ; 0x168de
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $55
	dw StageRedFieldTopBaseGameBoyGfx + $2b0
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00

StaryuTileData_Top_GameBoy_1_3: ; 0x168e8
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $50
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $EA0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

StaryuTileData_Top_GameBoy_2_1: ; 0x168f2
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesSH tile $51
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $10E0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

StaryuTileData_Top_GameBoy_2_2: ; 0x168fc
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesSH tile $54
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1110
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

StaryuTileData_Top_GameBoy_2_3: ; 0x16906
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesSH tile $50
	dw StageRedFieldTopBaseGameBoyGfx + $260
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00

StaryuTileDataPointers_Top_GameBoyColor:
	dw StaryuTileData_Top_GameBoyColor_0
	dw StaryuTileData_Top_GameBoyColor_1
	dw StaryuTileData_Top_GameBoyColor_2
	dw StaryuTileData_Top_GameBoyColor_2

StaryuTileData_Top_GameBoyColor_0: ;0x16918
	db $01
	dw StaryuTileData_Top_GameBoyColor_0_1

StaryuTileData_Top_GameBoyColor_1: ;0x1691b
	db $01
	dw StaryuTileData_Top_GameBoyColor_1_1

StaryuTileData_Top_GameBoyColor_2: ;0x1691e
	db $01
	dw StaryuTileData_Top_GameBoyColor_2_1

StaryuTileData_Top_GameBoyColor_0_1: ; 0x16921
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $03
	dw vBGMap + $1C6
	db $C3, $C4, $C5

	db $02
	dw vBGMap + $1E7
	db $C6, $C7

	db $01
	dw vBGMap + $207
	db $C8

	db $00

StaryuTileData_Top_GameBoyColor_1_1: ; 0x16934
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $03
	dw vBGMap + $1C6
	db $CD, $CE, $C5

	db $02
	dw vBGMap + $1E7
	db $C6, $C7

	db $01
	dw vBGMap + $207
	db $C8

	db $00

StaryuTileData_Top_GameBoyColor_2_1: ; 0x16947
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $03
	dw vBGMap + $1C6
	db $C3, $C4, $C9

	db $02
	dw vBGMap + $1E7
	db $CA, $CB

	db $01
	dw vBGMap + $207
	db $CC

	db $00

StaryuTileDataPointers_Bottom_GameBoy:
	dw StaryuTileData_Bottom_GameBoy_0
	dw StaryuTileData_Bottom_GameBoy_1

StaryuTileData_Bottom_GameBoy_0: ; 0x1695e
	db $01
	dw StaryuTileData_Bottom_GameBoy_0_1

StaryuTileData_Bottom_GameBoy_1: ; 0x16961
	db $01
	dw StaryuTileData_Bottom_GameBoy_1_1

StaryuTileData_Bottom_GameBoy_0_1: ; 0x16964
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02
	dw vBGMap + $40
	db $BE, $BF

	db $02
	dw vBGMap + $60
	db $C0, $C1

	db $00

StaryuTileData_Bottom_GameBoy_1_1: ; 0x16972
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02
	dw vBGMap + $40
	db $C2, $C3

	db $02
	dw vBGMap + $60
	db $C4, $C5

	db $00

StaryuTileDataPointers_Bottom_GameBoyColor:
	dw StaryuTileData_Bottom_GameBoyColor_0
	dw StaryuTileData_Bottom_GameBoyColor_1

StaryuTileData_Bottom_GameBoyColor_0: ; 0x16984
	db $01
	dw StaryuTileData_Bottom_GameBoyColor_0_1

StaryuTileData_Bottom_GameBoyColor_1: ; 0x16987
	db $01
	dw StaryuTileData_Bottom_GameBoyColor_1_1

StaryuTileData_Bottom_GameBoyColor_0_1: ; 0x1698a
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02
	dw vBGMap + $40
	db $BC, $BD

	db $02
	dw vBGMap + $60
	db $BE, $BF

	db $00

StaryuTileData_Bottom_GameBoyColor_1_1: ; 0x16998
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02
	dw vBGMap + $40
	db $C0, $C1

	db $02
	dw vBGMap + $60
	db $C2, $C3

	db $00
