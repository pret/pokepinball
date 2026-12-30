SlotCaveCoverTileDataPointers_RedField_GameBoy:
	dw SlotCaveCoverTileData_RedField_GameBoy_Top_Closed
	dw SlotCaveCoverTileData_RedField_GameBoy_Top_Open
	dw SlotCaveCoverTileData_RedField_GameBoy_Bottom_Closed
	dw SlotCaveCoverTileData_RedField_GameBoy_Bottom_Open

SlotCaveCoverTileData_RedField_GameBoy_Top_Closed: ; 0x16455
	db $01
	dw SlotCaveCoverTileData_RedField_GameBoy_Top_Closed_1

SlotCaveCoverTileData_RedField_GameBoy_Top_Open: ; 0x16458
	db $01
	dw SlotCaveCoverTileData_RedField_GameBoy_Top_Open_1

SlotCaveCoverTileData_RedField_GameBoy_Bottom_Closed: ; 0x1645b
	db $02
	dw SlotCaveCoverTileData_RedField_GameBoy_Bottom_Closed_1
	dw SlotCaveCoverTileData_RedField_GameBoy_Bottom_Closed_2

SlotCaveCoverTileData_RedField_GameBoy_Bottom_Open: ; 0x16460
	db $02
	dw SlotCaveCoverTileData_RedField_GameBoy_Bottom_Open_1
	dw SlotCaveCoverTileData_RedField_GameBoy_Bottom_Open_2

SlotCaveCoverTileData_RedField_GameBoy_Top_Closed_1: ; 0x16465
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $46
	dw StageRedFieldTopBaseGameBoyGfx + $1c0
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00

SlotCaveCoverTileData_RedField_GameBoy_Top_Open_1: ; 0x1646f
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesSH tile $46
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $340
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

SlotCaveCoverTileData_RedField_GameBoy_Bottom_Closed_1: ; 0x16479
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $48
	dw StageRedFieldBottomBaseGameBoyGfx + $c80
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00

SlotCaveCoverTileData_RedField_GameBoy_Bottom_Closed_2: ; 0x16483
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $4A
	dw StageRedFieldBottomBaseGameBoyGfx + $CA0
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00

SlotCaveCoverTileData_RedField_GameBoy_Bottom_Open_1: ; 0x1648D
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $48
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $340
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

SlotCaveCoverTileData_RedField_GameBoy_Bottom_Open_2: ; 0x16497
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $4A
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $360
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

SlotCaveCoverTileDataPointers_RedField_GameBoyColor:
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Top_Closed
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Top_Open
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Closed
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Open

SlotCaveCoverTileData_RedField_GameBoyColor_Top_Closed: ; 0x164a9
	db $01
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Top_Closed_1

SlotCaveCoverTileData_RedField_GameBoyColor_Top_Open: ; 0x164ac
	db $01
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Top_Open_1

SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Closed: ; 0x164af
	db $01
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Closed_1

SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Open: ; 0x164b2
	db $01
	dw SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Open_1

SlotCaveCoverTileData_RedField_GameBoyColor_Top_Closed_1: ; 0x164b5
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $02
	dw vBGMap + $229
	db $d4, $d5

	db $00

SlotCaveCoverTileData_RedField_GameBoyColor_Top_Open_1: ; 0x164be
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $02

	dw vBGMap + $229
	db $d6, $d7

	db $00

SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Closed_1: ; 0x164c7
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02
	dw vBGMap + $9
	db $38, $39

	db $02
	dw vBGMap + $29
	db $3a, $3b

	db $00

SlotCaveCoverTileData_RedField_GameBoyColor_Bottom_Open_1: ; 0x164d5
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02
	dw vBGMap + $9
	db $3c, $3d

	db $02
	dw vBGMap + $29
	db $3e, $3f

	db $00
