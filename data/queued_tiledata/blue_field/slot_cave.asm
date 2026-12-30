SlotCaveCoverTileDataPointers_BlueField_GameBoy:
	dw SlotCaveCoverTileData_BlueField_GameBoy_Top_Closed
	dw SlotCaveCoverTileData_BlueField_GameBoy_Top_Open
	dw SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Closed
	dw SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Open

SlotCaveCoverTileData_BlueField_GameBoy_Top_Closed: ; 0x1e926
	db $01
	dw SlotCaveCoverTileData_BlueField_GameBoy_Top_Closed_1

SlotCaveCoverTileData_BlueField_GameBoy_Top_Open: ; 0x1e929
	db $01
	dw SlotCaveCoverTileData_BlueField_GameBoy_Top_Open_1

SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Closed: ; 0x1e92c
	db $02
	dw SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Closed_1
	dw SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Closed_2

SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Open: ; 0x1e931
	db $02
	dw SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Open_1
	dw SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Open_2

SlotCaveCoverTileData_BlueField_GameBoy_Top_Closed_1: ; 0x1e936
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $229
	db $EE, $EF

	db $00 ; terminator

SlotCaveCoverTileData_BlueField_GameBoy_Top_Open_1: ; 0x1e93f
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $229
	db $F0, $F1

	db $00 ; terminator

SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Closed_1: ; 0x1e948
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $1F
	dw StageBlueFieldBottomBaseGameBoyGfx + $9F0
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Closed_2: ; 0x1e952
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $21
	dw StageBlueFieldBottomBaseGameBoyGfx + $A10
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Open_1: ; 0x1e95c
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $1F
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1BC0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

SlotCaveCoverTileData_BlueField_GameBoy_Bottom_Open_2: ; 0x1e966
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $21
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1BE0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

SlotCaveCoverTileDataPointers_BlueField_GameBoyColor:
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Closed
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Open
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Closed
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Open

SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Closed: ; 0x1e978
	db $02
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Closed_1
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Closed_2

SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Open: ; 0x1e97d
	db $01
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Open_1

SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Closed: ; 0x1e980
	db $01
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Closed_1

SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Open: ; 0x1e983
	db $01
	dw SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Open_1

SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Closed_1: ; 0x1e986
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $229
	db $F0, $F1

	db $00 ; terminator

SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Closed_2: ; 0x1e98F
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $224
	db $D8

	db $01 ; number of tiles
	dw vBGMap + $22f
	db $EC

	db $00 ; terminator

SlotCaveCoverTileData_BlueField_GameBoyColor_Top_Open_1: ; 0x1e99b
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $229
	db $F2, $F3

	db $00 ; terminator

SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Closed_1: ; 0x1e9a4
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $9809
	db $15, $16

	db $02 ; terminator
	dw vBGMap + $29
	db $17, $18

	db $00 ; terminator

SlotCaveCoverTileData_BlueField_GameBoyColor_Bottom_Open_1: ; 0x1e9b2
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $9
	db $19, $1A

	db $02 ; terminator
	dw vBGMap + $29
	db $1B, $1C

	db $00 ; terminator
