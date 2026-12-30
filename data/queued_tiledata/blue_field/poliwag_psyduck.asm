PsyduckOrPoliwagTileDataPointers_GameBoy:
	dw PsyduckOrPoliwagTileData_GameBoy_0
	dw PsyduckOrPoliwagTileData_GameBoy_1
	dw PsyduckOrPoliwagTileData_GameBoy_2
	dw PsyduckOrPoliwagTileData_GameBoy_3
	dw PsyduckOrPoliwagTileData_GameBoy_4
	dw PsyduckOrPoliwagTileData_GameBoy_5
	dw PsyduckOrPoliwagTileData_GameBoy_6

PsyduckOrPoliwagTileData_GameBoy_0: ; 0x1df74
	db $01
	dw PsyduckOrPoliwagTileData_GameBoy_0_1

PsyduckOrPoliwagTileData_GameBoy_1: ; 0x1df77
	db $01
	dw PsyduckOrPoliwagTileData_GameBoy_1_1

PsyduckOrPoliwagTileData_GameBoy_2: ; 0x1df7a
	db $02
	dw PsyduckOrPoliwagTileData_GameBoy_2_1
	dw PsyduckOrPoliwagTileData_GameBoy_2_2

PsyduckOrPoliwagTileData_GameBoy_3: ; 0x1df7f
	db $02
	dw PsyduckOrPoliwagTileData_GameBoy_3_1
	dw PsyduckOrPoliwagTileData_GameBoy_3_2

PsyduckOrPoliwagTileData_GameBoy_4: ; 0x1df84
	db $02
	dw PsyduckOrPoliwagTileData_GameBoy_4_1
	dw PsyduckOrPoliwagTileData_GameBoy_4_2

PsyduckOrPoliwagTileData_GameBoy_5: ; 0x1df89
	db $02
	dw PsyduckOrPoliwagTileData_GameBoy_5_1
	dw PsyduckOrPoliwagTileData_GameBoy_5_2

PsyduckOrPoliwagTileData_GameBoy_6: ; 0x1df8e
	db $02
	dw PsyduckOrPoliwagTileData_GameBoy_6_1
	dw PsyduckOrPoliwagTileData_GameBoy_6_2

PsyduckOrPoliwagTileData_GameBoy_0_1: ; 0x1df93
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $A3
	db $4A

	db $01 ; number of tiles
	dw vBGMap + $C3
	db $4B

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoy_1_1: ; 0x1df9f
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $A3
	db $4C

	db $01 ; number of tiles
	dw vBGMap + $C3
	db $4D

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoy_2_1: ; 0x1dfab
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $4E
	dw StageBlueFieldBottomBaseGameBoyGfx + $CE0
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagTileData_GameBoy_2_2: ; 0x1dfb5
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $51
	dw StageBlueFieldBottomBaseGameBoyGfx + $D10
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagTileData_GameBoy_3_1: ; 0x1dfbf
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $4E
	dw StageBlueFieldBottomBaseGameBoyGfx + $D30
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagTileData_GameBoy_3_2: ; 0x1dfc9
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $51
	dw StageBlueFieldBottomBaseGameBoyGfx + $D60
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagTileData_GameBoy_4_1: ; 0x1dfd3
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $4E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $20B0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagTileData_GameBoy_4_2: ; 0x1dfdd
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $51
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $20E0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagTileData_GameBoy_5_1: ; 0x1dfe7
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $4E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2100
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagTileData_GameBoy_5_2: ; 0x1dff1
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $51
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2130
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagTileData_GameBoy_6_1: ; 0x1dffb
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $4E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2150
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagTileData_GameBoy_6_2: ; 0x1e005
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $51
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2180
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagTileDataPointers_GameBoyColor:
	dw PsyduckOrPoliwagTileData_GameBoyColor_0
	dw PsyduckOrPoliwagTileData_GameBoyColor_1
	dw PsyduckOrPoliwagTileData_GameBoyColor_2
	dw PsyduckOrPoliwagTileData_GameBoyColor_3
	dw PsyduckOrPoliwagTileData_GameBoyColor_4
	dw PsyduckOrPoliwagTileData_GameBoyColor_5
	dw PsyduckOrPoliwagTileData_GameBoyColor_6

PsyduckOrPoliwagTileData_GameBoyColor_0: ; 0x1e01d
	db $01
	dw PsyduckOrPoliwagTileData_GameBoyColor_0_1

PsyduckOrPoliwagTileData_GameBoyColor_1: ; 0x1e020
	db $01
	dw PsyduckOrPoliwagTileData_GameBoyColor_1_1

PsyduckOrPoliwagTileData_GameBoyColor_2: ; 0x1e023
	db $01
	dw PsyduckOrPoliwagTileData_GameBoyColor_2_1

PsyduckOrPoliwagTileData_GameBoyColor_3: ; 0x1e026
	db $01
	dw PsyduckOrPoliwagTileData_GameBoyColor_3_1

PsyduckOrPoliwagTileData_GameBoyColor_4: ; 0x1e029
	db $01
	dw PsyduckOrPoliwagTileData_GameBoyColor_4_1

PsyduckOrPoliwagTileData_GameBoyColor_5: ; 0x1e02c
	db $01
	dw PsyduckOrPoliwagTileData_GameBoyColor_5_1

PsyduckOrPoliwagTileData_GameBoyColor_6: ; 0x1e02f
	db $01
	dw PsyduckOrPoliwagTileData_GameBoyColor_6_1

PsyduckOrPoliwagTileData_GameBoyColor_0_1: ; 0x1e032
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $A3
	db $35

	db $01 ; number of tiles
	dw vBGMap + $C3
	db $36

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoyColor_1_1: ; 0x1e03e
	dw LoadQueuedTileIds
	db $02 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $A3
	db $37

	db $01 ; number of tiles
	dw vBGMap + $C3
	db $38

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoyColor_2_1: ; 0x1e04a
	dw LoadQueuedTileIds
	db $05 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $90
	db $4F

	db $02 ; number of tiles
	dw vBGMap + $AF
	db $50, $51

	db $02 ; number of tiles
	dw vBGMap + $CF
	db $52, $53

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoyColor_3_1: ; 0x1e05c
	dw LoadQueuedTileIds
	db $05 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $90
	db $54

	db $02 ; number of tiles
	dw vBGMap + $AF
	db $55, $56

	db $02 ; number of tiles
	dw vBGMap + $CF
	db $57, $58

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoyColor_4_1: ; 0x1e06e
	dw LoadQueuedTileIds
	db $05 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $90
	db $59

	db $02 ; number of tiles
	dw vBGMap + $AF
	db $5A, $5B

	db $02 ; number of tiles
	dw vBGMap + $CF
	db $5C, $5D

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoyColor_5_1: ; 0x1e080
	dw LoadQueuedTileIds
	db $05 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $90
	db $59

	db $02 ; number of tiles
	dw vBGMap + $AF
	db $5A, $5E

	db $02 ; number of tiles
	dw vBGMap + $CF
	db $5C, $5F

	db $00 ; terminator

PsyduckOrPoliwagTileData_GameBoyColor_6_1: ; 0x1e092
	dw LoadQueuedTileIds
	db $05 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $90
	db $60

	db $02 ; number of tiles
	dw vBGMap + $AF
	db $61, $62

	db $02 ; number of tiles
	dw vBGMap + $CF
	db $63, $64

	db $00 ; terminator

PsyduckOrPoliwagNumberTileDataPointers_GameBoy:
	dw PsyduckOrPoliwagNumberTileData_GameBoy_0
	dw PsyduckOrPoliwagNumberTileData_GameBoy_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_2
	dw PsyduckOrPoliwagNumberTileData_GameBoy_3
	dw PsyduckOrPoliwagNumberTileData_GameBoy_4
	dw PsyduckOrPoliwagNumberTileData_GameBoy_5
	dw PsyduckOrPoliwagNumberTileData_GameBoy_6
	dw PsyduckOrPoliwagNumberTileData_GameBoy_7
	dw PsyduckOrPoliwagNumberTileData_GameBoy_8
	dw PsyduckOrPoliwagNumberTileData_GameBoy_9

PsyduckOrPoliwagNumberTileData_GameBoy_0: ; 0x1e0b8
	db $03
	dw PsyduckOrPoliwagNumberTileData_GameBoy_0_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_0_2
	dw PsyduckOrPoliwagNumberTileData_GameBoy_0_3

PsyduckOrPoliwagNumberTileData_GameBoy_1: ; 0x1e0bf
	db $03
	dw PsyduckOrPoliwagNumberTileData_GameBoy_1_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_1_2
	dw PsyduckOrPoliwagNumberTileData_GameBoy_1_3

PsyduckOrPoliwagNumberTileData_GameBoy_2: ; 0x1e0c6
	db $03
	dw PsyduckOrPoliwagNumberTileData_GameBoy_2_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_2_2
	dw PsyduckOrPoliwagNumberTileData_GameBoy_2_3

PsyduckOrPoliwagNumberTileData_GameBoy_3: ; 0x1e0cd
	db $03
	dw PsyduckOrPoliwagNumberTileData_GameBoy_3_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_3_2
	dw PsyduckOrPoliwagNumberTileData_GameBoy_3_3

PsyduckOrPoliwagNumberTileData_GameBoy_4: ; 0x1e0d4
	db $02
	dw PsyduckOrPoliwagNumberTileData_GameBoy_4_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_4_2

PsyduckOrPoliwagNumberTileData_GameBoy_5: ; 0x1e0d9
	db $02
	dw PsyduckOrPoliwagNumberTileData_GameBoy_5_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_5_2

PsyduckOrPoliwagNumberTileData_GameBoy_6: ; 0x1e0de
	db $02
	dw PsyduckOrPoliwagNumberTileData_GameBoy_6_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_6_2

PsyduckOrPoliwagNumberTileData_GameBoy_7: ; 0x1e0e3
	db $02
	dw PsyduckOrPoliwagNumberTileData_GameBoy_7_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_7_2

PsyduckOrPoliwagNumberTileData_GameBoy_8: ; 0x1e0e8
	db $02
	dw PsyduckOrPoliwagNumberTileData_GameBoy_8_1
	dw PsyduckOrPoliwagNumberTileData_GameBoy_8_2

PsyduckOrPoliwagNumberTileData_GameBoy_9: ; 0x1e0ed
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoy_9_1

PsyduckOrPoliwagNumberTileData_GameBoy_0_1: ; 0x1e0f0
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $41
	dw StageBlueFieldBottomBaseGameBoyGfx + $C10
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_0_2: ; 0x1e0fa
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $44
	dw StageBlueFieldBottomBaseGameBoyGfx + $C40
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_0_3: ; 0x1e104
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $47
	dw StageBlueFieldBottomBaseGameBoyGfx + $C70
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_1_1: ; 0x1e10e
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $41
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1FC0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_1_2: ; 0x1e118
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $44
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2050
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_1_3: ; 0x1e122
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $47
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2080
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_2_1: ; 0x1e12c
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $41
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1FF0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_2_2: ; 0x1e136
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $44
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2050
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_2_3: ; 0x1e140
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $47
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2080
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_3_1: ; 0x1e14a
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $41
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2020
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_3_2: ; 0x1e154
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $44
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2050
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_3_3: ; 0x1e15e
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $47
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2080
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_4_1: ; 0x1e168
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $58
	dw StageBlueFieldBottomBaseGameBoyGfx + $D80
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_4_2: ; 0x1e172
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $5A
	dw StageBlueFieldBottomBaseGameBoyGfx + $DA0
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_5_1: ; 0x1e17c
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $58
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $21A0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_5_2: ; 0x1e186
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $5A
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $21E0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_6_1: ; 0x1e190
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $58
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $21A0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_6_2: ; 0x1e19a
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $5A
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2210
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_7_1: ; 0x1e1a4
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $58
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $21C0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_7_2: ; 0x1e1ae
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $5A
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $2240
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_8_1: ; 0x1e1b8
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $44
	dw StageBlueFieldBottomBaseGameBoyGfx + $C40
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_8_2: ; 0x1e1c2
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $47
	dw StageBlueFieldBottomBaseGameBoyGfx + $C70
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileData_GameBoy_9_1: ; 0x1e1cc
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $58
	dw StageBlueFieldBottomBaseGameBoyGfx + $D80
	db Bank(StageBlueFieldBottomBaseGameBoyGfx)
	db $00

PsyduckOrPoliwagNumberTileDataPointers_GameBoyColor:
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_0
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_1
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_2
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_3
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_4
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_5
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_6
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_7
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_8
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_9
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_10
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_11
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_12
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_13
	
PsyduckOrPoliwagNumberTileData_GameBoyColor_0: ; 0x1e1f2
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_0_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_1: ; 0x1e1f5
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_1_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_2: ; 0x1e1f8
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_2_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_3: ; 0x1e1fb
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_3_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_4: ; 0x1e1fe
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_4_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_5: ; 0x1e201
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_5_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_6: ; 0x1e204
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_6_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_7: ; 0x1e207
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_7_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_8: ; 0x1e20a
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_8_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_9: ; 0x1e20d
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_9_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_10: ; 0x1e210
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_10_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_11: ; 0x1e213
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_11_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_12: ; 0x1e216
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_12_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_13: ; 0x1e219
	db $01
	dw PsyduckOrPoliwagNumberTileData_GameBoyColor_13_1

PsyduckOrPoliwagNumberTileData_GameBoyColor_0_1: ; 0x1e21c
	dw LoadQueuedTileIds
	db $0C ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $60
	db $36, $37, $38

	db $03 ; number of tiles
	dw vBGMap + $80
	db $39, $3A, $3B

	db $03 ; number of tiles
	dw vBGMap + $A0
	db $4C, $4D, $4E

	db $03 ; number of tiles
	dw vBGMap + $C0
	db $4F, $50, $51

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_1_1: ; 0x1e238
	dw LoadQueuedTileIds
	db $0C ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $60
	db $3C, $37, $38

	db $03 ; number of tiles
	dw vBGMap + $80
	db $3D, $3E, $3B

	db $03 ; number of tiles
	dw vBGMap + $A0
	db $52, $53, $54

	db $03 ; number of tiles
	dw vBGMap + $C0
	db $55, $56, $57

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_2_1: ; 0x1e254
	dw LoadQueuedTileIds
	db $0C ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $60
	db $40, $41, $38

	db $03 ; number of tiles
	dw vBGMap + $80
	db $42, $43, $3B

	db $03 ; number of tiles
	dw vBGMap + $A0
	db $52, $53, $54

	db $03 ; number of tiles
	dw vBGMap + $C0
	db $55, $56, $57

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_3_1: ; 0x1e270
	dw LoadQueuedTileIds
	db $0C ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $60
	db $36, $46, $47

	db $03 ; number of tiles
	dw vBGMap + $80
	db $48, $49, $4A

	db $03 ; number of tiles
	dw vBGMap + $A0
	db $52, $53, $54

	db $03 ; number of tiles
	dw vBGMap + $C0
	db $55, $56, $57

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_4_1: ; 0x1e28c
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $91
	db $4D, $65, $4E

	db $03 ; number of tiles
	dw vBGMap + $B1
	db $66, $67, $68

	db $03 ; number of tiles
	dw vBGMap + $D1
	db $69, $6A, $6B

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_5_1: ; 0x1e2a2
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $91
	db $4D, $6C, $4E

	db $03 ; number of tiles
	dw vBGMap + $B1
	db $6D, $6E, $68

	db $03 ; number of tiles
	dw vBGMap + $D1
	db $6F, $70, $6B

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_6_1: ; 0x1e2b8
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $91
	db $4D, $6C, $4E

	db $03 ; number of tiles
	dw vBGMap + $B1
	db $66, $72, $68

	db $03 ; number of tiles
	dw vBGMap + $D1
	db $69, $73, $6B

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_7_1: ; 0x1e2ce
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $91
	db $4D, $75, $4E

	db $03 ; number of tiles
	dw vBGMap + $B1
	db $66, $76, $77

	db $03 ; number of tiles
	dw vBGMap + $D1
	db $69, $78, $79

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_8_1: ; 0x1e2e4
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $80
	db $3F, $3A, $3B

	db $03 ; number of tiles
	dw vBGMap + $A0
	db $4C, $4D, $4E

	db $03 ; number of tiles
	dw vBGMap + $C0
	db $4F, $50, $51

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_9_1: ; 0x1e2fa
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $80
	db $44, $45, $3B

	db $03 ; number of tiles
	dw vBGMap + $A0
	db $4C, $4D, $4E

	db $03 ; number of tiles
	dw vBGMap + $C0
	db $4F, $50, $51

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_10_1: ; 0x1e310
	dw LoadQueuedTileIds
	db $09 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $80
	db $39, $4B, $4A

	db $03 ; number of tiles
	dw vBGMap + $A0
	db $4C, $4D, $4E

	db $03 ; number of tiles
	dw vBGMap + $C0
	db $4F, $50, $51

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_11_1: ; 0x1e326
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $91
	db $4D, $65, $4E

	db $03 ; number of tiles
	dw vBGMap + $B1
	db $6D, $71, $68

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_12_1: ; 0x1e336
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $91
	db $4D, $65, $4E

	db $03 ; number of tiles
	dw vBGMap + $B1
	db $66, $74, $68

	db $00 ; terminator

PsyduckOrPoliwagNumberTileData_GameBoyColor_13_1: ; 0x1e346
	dw LoadQueuedTileIds
	db $06 ; total number of tiles

	db $03 ; number of tiles
	dw vBGMap + $91
	db $4D, $65, $4E

	db $03 ; number of tiles
	dw vBGMap + $B1
	db $66, $67, $77

	db $00 ; terminator
