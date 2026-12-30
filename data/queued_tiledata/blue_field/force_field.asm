ForceFieldTileDataPointers_GameBoy:
	dw ForceFieldTileData_GameBoy_0
	dw ForceFieldTileData_GameBoy_1
	dw ForceFieldTileData_GameBoy_2
	dw ForceFieldTileData_GameBoy_3

ForceFieldTileData_GameBoy_0: ; 0x1f1bd
	db $01
	dw ForceFieldTileData_GameBoy_0_1

ForceFieldTileData_GameBoy_1: ; 0x1f1c0
	db $01
	dw ForceFieldTileData_GameBoy_1_1

ForceFieldTileData_GameBoy_2: ; 0x1f1c3
	db $01
	dw ForceFieldTileData_GameBoy_2_1

ForceFieldTileData_GameBoy_3: ; 0x1f1c6
	db $01
	dw ForceFieldTileData_GameBoy_3_1

ForceFieldTileData_GameBoy_0_1: ; 0x1f1c9
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $189
	db $70, $71

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $72, $73

	db $00 ; terminator

ForceFieldTileData_GameBoy_1_1: ; 0x1f1d7
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $189
	db $74, $75

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $76, $77

	db $00 ; terminator

ForceFieldTileData_GameBoy_2_1: ; 0x1f1e5
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $189
	db $78, $79

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $7A, $7B

	db $00 ; terminator

ForceFieldTileData_GameBoy_3_1: ; 0x1f1f3
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $189
	db $7C, $7D

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $7E, $7F

	db $00 ; terminator

ForceFieldTileDataPointers_GameBoyColor:
	dw ForceFieldTileData_GameBoyColor_0
	dw ForceFieldTileData_GameBoyColor_1
	dw ForceFieldTileData_GameBoyColor_2
	dw ForceFieldTileData_GameBoyColor_3

ForceFieldTileData_GameBoyColor_0: ; 0x1f209
	db $01
	dw ForceFieldTileData_GameBoyColor_0_1

ForceFieldTileData_GameBoyColor_1: ; 0x1f20c
	db $01
	dw ForceFieldTileData_GameBoyColor_1_1

ForceFieldTileData_GameBoyColor_2: ; 0x1f20f
	db $01
	dw ForceFieldTileData_GameBoyColor_2_1

ForceFieldTileData_GameBoyColor_3: ; 0x1f212
	db $01
	dw ForceFieldTileData_GameBoyColor_3_1

ForceFieldTileData_GameBoyColor_0_1: ; 0x1f215
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $02 ; number of otiles
	dw vBGMap + $189
	db $6C, $6D

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $6E, $6F

	db $02
	dw vBGMap + $1c9
	db $70, $71

	db $00 ; terminator

ForceFieldTileData_GameBoyColor_1_1: ; 0x1f228
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $02 ; number of otiles
	dw vBGMap + $189
	db $72, $80

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $73, $74

	db $02
	dw vBGMap + $1c9
	db $75, $80

	db $00 ; terminator

ForceFieldTileData_GameBoyColor_2_1: ; 0x1f23b
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $02 ; number of otiles
	dw vBGMap + $189
	db $76, $77

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $78, $79

	db $02
	dw vBGMap + $1c9
	db $7A, $7B

	db $00 ; terminator

ForceFieldTileData_GameBoyColor_3_1: ; 0x1f24e
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $02 ; number of otiles
	dw vBGMap + $189
	db $80, $7C

	db $02 ; number of tiles
	dw vBGMap + $1a9
	db $7D, $7E

	db $02
	dw vBGMap + $1c9
	db $80, $7F

	db $00 ; terminator
