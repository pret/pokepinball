DiglettTileDataPointers_RedField_GameBoy: ; 0x14a11
	dw DiglettTileData_RedField_GameBoy_0
	dw DiglettTileData_RedField_GameBoy_1
	dw DiglettTileData_RedField_GameBoy_2
	dw DiglettTileData_RedField_GameBoy_3
	dw DiglettTileData_RedField_GameBoy_4
	dw DiglettTileData_RedField_GameBoy_5

DiglettTileData_RedField_GameBoy_0: ; 0x14a1d
	db $01
	dw DiglettTileData_RedField_GameBoy_0_1

DiglettTileData_RedField_GameBoy_1: ; 0x14a20
	db $01
	dw DiglettTileData_RedField_GameBoy_1_1

DiglettTileData_RedField_GameBoy_2: ; 0x14a23
	db $01
	dw DiglettTileData_RedField_GameBoy_2_1

DiglettTileData_RedField_GameBoy_3: ; 0x14a26
	db $01
	dw DiglettTileData_RedField_GameBoy_3_1

DiglettTileData_RedField_GameBoy_4: ; 0x14a29
	db $01
	dw DiglettTileData_RedField_GameBoy_4_1

DiglettTileData_RedField_GameBoy_5: ; 0x14a2c
	db $01
	dw DiglettTileData_RedField_GameBoy_5_1

DiglettTileData_RedField_GameBoy_0_1: ; 0x14a2f
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $a3
	db $4C, $4D

	db $02 ; number of tiles
	dw vBGMap + $c3
	db $4E, $4F

	db $00  ; terminator

DiglettTileData_RedField_GameBoy_1_1: ; 0x14a3d
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $a3
	db $50, $51

	db $02 ; number of tiles
	dw vBGMap + $c3
	db $52, $53

	db $00  ; terminator

DiglettTileData_RedField_GameBoy_2_1: ; 0x14a4b
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $a3
	db $54, $80

	db $02 ; number of tiles
	dw vBGMap + $c3
	db $55, $80

	db $00  ; terminator

DiglettTileData_RedField_GameBoy_3_1: ; 0x14a59
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $af
	db $56, $57

	db $02 ; number of tiles
	dw vBGMap + $cf
	db $58, $59

	db $00  ; terminator

DiglettTileData_RedField_GameBoy_4_1: ; 0x14a67
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $af
	db $5a, $5b

	db $02 ; number of tiles
	dw vBGMap + $cf
	db $5c, $5d

	db $00  ; terminator

DiglettTileData_RedField_GameBoy_5_1: ; 0x14a75
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $af
	db $80, $5e

	db $02 ; number of tiles
	dw vBGMap + $cf
	db $80, $5f

	db $00  ; terminator

DiglettTileDataPointers_RedField_GameBoyColor:
	dw DiglettTileData_RedField_GameBoyColor_0
	dw DiglettTileData_RedField_GameBoyColor_1
	dw DiglettTileData_RedField_GameBoyColor_2
	dw DiglettTileData_RedField_GameBoyColor_3
	dw DiglettTileData_RedField_GameBoyColor_4
	dw DiglettTileData_RedField_GameBoyColor_5

DiglettTileData_RedField_GameBoyColor_0: ; 0x14a8f
	db $01
	dw DiglettTileData_RedField_GameBoyColor_0_1

DiglettTileData_RedField_GameBoyColor_1: ; 0x14a92
	db $01
	dw DiglettTileData_RedField_GameBoyColor_1_1

DiglettTileData_RedField_GameBoyColor_2: ; 0x14a95
	db $01
	dw DiglettTileData_RedField_GameBoyColor_2_1

DiglettTileData_RedField_GameBoyColor_3: ; 0x14a98
	db $01
	dw DiglettTileData_RedField_GameBoyColor_3_1

DiglettTileData_RedField_GameBoyColor_4: ; 0x14a9b
	db $01
	dw DiglettTileData_RedField_GameBoyColor_4_1

DiglettTileData_RedField_GameBoyColor_5: ; 0x14a9e
	db $01
	dw DiglettTileData_RedField_GameBoyColor_5_1

DiglettTileData_RedField_GameBoyColor_0_1: ; 0x14aa1
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $a3
	db $54, $55

	db $02 ; number of tiles
	dw vBGMap + $c3
	db $56, $57

	db $00

DiglettTileData_RedField_GameBoyColor_1_1: ; 0x14aaf
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $a3
	db $58, $59

	db $02 ; number of tiles
	dw vBGMap + $c3
	db $5A, $5B

	db $00 ; terminator

DiglettTileData_RedField_GameBoyColor_2_1: ; 0x14abd
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $a3
	db $5C, $80

	db $02 ; number of tiles
	dw vBGMap + $c3
	db $5D, $80

	db $00 ; terminator

DiglettTileData_RedField_GameBoyColor_3_1: ; 0x14acb
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $af
	db $55, $54

	db $02 ; number of tiles
	dw vBGMap + $cf
	db $57, $56

	db $00 ; terminator

DiglettTileData_RedField_GameBoyColor_4_1: ; 0x14ad9
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $af
	db $59, $58

	db $02 ; number of tiles
	dw vBGMap + $cf
	db $5B, $5A

	db $00 ; terminator

DiglettTileData_RedField_GameBoyColor_5_1: ; 0x14ae7
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $af
	db $80, $5C

	db $02 ; number of tiles
	dw vBGMap + $cf
	db $80, $5D

	db $00 ; terminator

DiglettNumberTileDataPointers_RedField_GameBoy: ; 0x14af5
	dw DiglettNumberTileData_RedField_GameBoy_0
	dw DiglettNumberTileData_RedField_GameBoy_1
	dw DiglettNumberTileData_RedField_GameBoy_2
	dw DiglettNumberTileData_RedField_GameBoy_3
	dw DiglettNumberTileData_RedField_GameBoy_4
	dw DiglettNumberTileData_RedField_GameBoy_5
	dw DiglettNumberTileData_RedField_GameBoy_6
	dw DiglettNumberTileData_RedField_GameBoy_7

DiglettNumberTileData_RedField_GameBoy_0: ; 0x14b05
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_0_1
	dw DiglettNumberTileData_RedField_GameBoy_0_2
	dw DiglettNumberTileData_RedField_GameBoy_0_3
	dw DiglettNumberTileData_RedField_GameBoy_0_4

DiglettNumberTileData_RedField_GameBoy_1: ; 0x14b0e
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_1_1
	dw DiglettNumberTileData_RedField_GameBoy_1_2
	dw DiglettNumberTileData_RedField_GameBoy_1_3
	dw DiglettNumberTileData_RedField_GameBoy_1_4

DiglettNumberTileData_RedField_GameBoy_2: ; 0x14b17
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_2_1
	dw DiglettNumberTileData_RedField_GameBoy_2_2
	dw DiglettNumberTileData_RedField_GameBoy_2_3
	dw DiglettNumberTileData_RedField_GameBoy_2_4

DiglettNumberTileData_RedField_GameBoy_3: ; 0x14b20
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_3_1
	dw DiglettNumberTileData_RedField_GameBoy_3_2
	dw DiglettNumberTileData_RedField_GameBoy_3_3
	dw DiglettNumberTileData_RedField_GameBoy_3_4

DiglettNumberTileData_RedField_GameBoy_4: ; 0x14b29
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_4_1
	dw DiglettNumberTileData_RedField_GameBoy_4_2
	dw DiglettNumberTileData_RedField_GameBoy_4_3
	dw DiglettNumberTileData_RedField_GameBoy_4_4

DiglettNumberTileData_RedField_GameBoy_5: ; 0x14b32
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_5_1
	dw DiglettNumberTileData_RedField_GameBoy_5_2
	dw DiglettNumberTileData_RedField_GameBoy_5_3
	dw DiglettNumberTileData_RedField_GameBoy_5_4

DiglettNumberTileData_RedField_GameBoy_6: ; 0x14b3b
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_6_1
	dw DiglettNumberTileData_RedField_GameBoy_6_2
	dw DiglettNumberTileData_RedField_GameBoy_6_3
	dw DiglettNumberTileData_RedField_GameBoy_6_4

DiglettNumberTileData_RedField_GameBoy_7: ; 0x14b44
	db $04
	dw DiglettNumberTileData_RedField_GameBoy_7_1
	dw DiglettNumberTileData_RedField_GameBoy_7_2
	dw DiglettNumberTileData_RedField_GameBoy_7_3
	dw DiglettNumberTileData_RedField_GameBoy_7_4

DiglettNumberTileData_RedField_GameBoy_0_1: ; 0x14b4d
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $26
	dw StageRedFieldBottomBaseGameBoyGfx + $a60
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_0_2: ; 0x14b57
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $29
	dw StageRedFieldBottomBaseGameBoyGfx + $a90
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_0_3: ; 0x14b61
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $2C
	dw StageRedFieldBottomBaseGameBoyGfx + $ac0
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_0_4: ; 0x14b6b
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $2F
	dw StageRedFieldBottomBaseGameBoyGfx + $af0
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_1_1: ; 0x14b75
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $26
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $720
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_1_2: ; 0x14b7f
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $29
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $750
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_1_3: ; 0x14b89
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $2C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $780
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_1_4: ; 0x14b93
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $2F
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $7B0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_2_1: ; 0x14b9d
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $26
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $7C0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_2_2: ; 0x14ba7
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $29
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $7F0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_2_3: ; 0x14bb1
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $2C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $820
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_2_4: ; 0x14bbb
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $2F
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $850
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_3_1: ; 0x14bc5
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $26
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $860
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_3_2: ; 0x14bcf
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $29
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $890
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_3_3: ; 0x14bd9
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $2C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $8C0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_3_4: ; 0x14be3
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $2F
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $8F0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_4_1: ; 0x14bed
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $30
	dw StageRedFieldBottomBaseGameBoyGfx + $B00
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_4_2: ; 0x14bf7
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $33
	dw StageRedFieldBottomBaseGameBoyGfx + $B30
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_4_3: ; 0x14c01
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $36
	dw StageRedFieldBottomBaseGameBoyGfx + $B60
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_4_4: ; 0x14c0b
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $39
	dw StageRedFieldBottomBaseGameBoyGfx + $B90
	db Bank(StageRedFieldBottomBaseGameBoyGfx)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_5_1: ; 0x14c15
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $30
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $900
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_5_2: ; 0x14c1f
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $33
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $930
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_5_3: ; 0x14c29
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $36
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $960
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_5_4: ; 0x14c33
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $39
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $990
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_6_1: ; 0x14c3d
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $30
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $9A0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_6_2: ; 0x14c47
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $33
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $9D0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_6_3: ; 0x14c51
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $36
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $A00
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_6_4: ; 0x14c5b
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $39
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $A30
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_7_1: ; 0x14c65
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $30
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $A40
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_7_2: ; 0x14c6f
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $33
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $A70
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_7_3: ; 0x14c79
	dw LoadQueuedTiles
	db $30 ; total number of bytes
	db $03 ; number of tiles
	dw vTilesBG tile $36
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $AA0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoy_7_4: ; 0x14c83
	dw LoadQueuedTiles
	db $10 ; total number of bytes
	db $01 ; number of tiles
	dw vTilesBG tile $39
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $AD0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

DiglettNumberTileDataPointers_RedField_GameBoyColor:
	dw DiglettNumberTileData_RedField_GameBoyColor_0
	dw DiglettNumberTileData_RedField_GameBoyColor_1
	dw DiglettNumberTileData_RedField_GameBoyColor_2
	dw DiglettNumberTileData_RedField_GameBoyColor_3
	dw DiglettNumberTileData_RedField_GameBoyColor_4
	dw DiglettNumberTileData_RedField_GameBoyColor_5
	dw DiglettNumberTileData_RedField_GameBoyColor_6
	dw DiglettNumberTileData_RedField_GameBoyColor_7

DiglettNumberTileData_RedField_GameBoyColor_0: ; 0x14c9d
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_0_1

DiglettNumberTileData_RedField_GameBoyColor_1: ; 0x14ca0
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_1_1

DiglettNumberTileData_RedField_GameBoyColor_2: ; 0x14ca3
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_2_1

DiglettNumberTileData_RedField_GameBoyColor_3: ; 0x14ca6
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_3_1

DiglettNumberTileData_RedField_GameBoyColor_4: ; 0x14ca9
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_4_1

DiglettNumberTileData_RedField_GameBoyColor_5: ; 0x14cac
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_5_1

DiglettNumberTileData_RedField_GameBoyColor_6: ; 0x14caf
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_6_1

DiglettNumberTileData_RedField_GameBoyColor_7: ; 0x14cb2
	db $01
	dw DiglettNumberTileData_RedField_GameBoyColor_7_1

DiglettNumberTileData_RedField_GameBoyColor_0_1: ; 0x14cb5
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $80
	db $06, $07

	db $03 ; number of tiles
	dw vBGMap + $a0
	db $08, $09, $0A

	db $03 ; number of tiles
	dw vBGMap + $c0
	db $0B, $0C, $0D

	db $02 ; number of tiles
	dw vBGMap + $e0
	db $0E, $0F

	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoyColor_1_1: ; 0x14ccf
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $80
	db $06, $07

	db $03 ; number of tiles
	dw vBGMap + $a0
	db $10, $11, $0A

	db $03 ; number of tiles
	dw vBGMap + $c0
	db $12, $13, $0D

	db $02 ; number of tiles
	dw vBGMap + $e0
	db $14, $15

	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoyColor_2_1: ; 0x14ce9
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $80
	db $06, $07

	db $03 ; number of tiles
	dw vBGMap + $a0
	db $10, $16, $17

	db $03 ; number of tiles
	dw vBGMap + $c0
	db $12, $18, $19

	db $02 ; number of tiles
	dw vBGMap + $e0
	db $14, $15

	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoyColor_3_1: ; 0x14d03
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $80
	db $1A, $1B

	db $03 ; number of tiles
	dw vBGMap + $a0
	db $1C, $1D, $17

	db $03 ; number of tiles
	dw vBGMap + $c0
	db $12, $18, $19

	db $02 ; number of tiles
	dw vBGMap + $e0
	db $14, $15

	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoyColor_4_1: ; 014d1d
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $92
	db $07, $06

	db $03 ; number of tiles
	dw vBGMap + $b1
	db $0A, $1E, $08

	db $03 ; number of tiles
	dw vBGMap + $d1
	db $22, $0C, $24

	db $02 ; number of tiles
	dw vBGMap + $f2
	db $0F, $0E

	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoyColor_5_1: ; 0x14d37
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $92
	db $07, $06

	db $03 ; number of tiles
	dw vBGMap + $b1
	db $0A, $1F, $10

	db $03 ; number of tiles
	dw vBGMap + $d1
	db $22, $13, $25

	db $02 ; number of tiles
	dw vBGMap + $f2
	db $15, $14

	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoyColor_6_1: ; 0x14d51
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $92
	db $07, $06

	db $03 ; number of tiles
	dw vBGMap + $b1
	db $17, $20, $10

	db $03 ; number of tiles
	dw vBGMap + $d1
	db $23, $18, $25

	db $02 ; number of tiles
	dw vBGMap + $f2
	db $15, $14

	db $00 ; terminator

DiglettNumberTileData_RedField_GameBoyColor_7_1: ; 0x14d6b
	dw LoadQueuedTileIds
	db $0A ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $92
	db $1B, $1A

	db $03 ; number of tiles
	dw vBGMap + $b1
	db $17, $21, $1C

	db $03 ; number of tiles
	dw vBGMap + $d1
	db $23, $18, $25

	db $02 ; number of tiles
	dw vBGMap + $f2
	db $15, $14

	db $00 ; terminator
