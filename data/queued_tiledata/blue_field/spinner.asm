SpinnerChargeTileDataPointers_BlueField_GameBoy:
	dw SpinnerChargeTileData_BlueField_GameBoy_0
	dw SpinnerChargeTileData_BlueField_GameBoy_1
	dw SpinnerChargeTileData_BlueField_GameBoy_2
	dw SpinnerChargeTileData_BlueField_GameBoy_3
	dw SpinnerChargeTileData_BlueField_GameBoy_4
	dw SpinnerChargeTileData_BlueField_GameBoy_5
	dw SpinnerChargeTileData_BlueField_GameBoy_6
	dw SpinnerChargeTileData_BlueField_GameBoy_7
	dw SpinnerChargeTileData_BlueField_GameBoy_8
	dw SpinnerChargeTileData_BlueField_GameBoy_9
	dw SpinnerChargeTileData_BlueField_GameBoy_10
	dw SpinnerChargeTileData_BlueField_GameBoy_11
	dw SpinnerChargeTileData_BlueField_GameBoy_12
	dw SpinnerChargeTileData_BlueField_GameBoy_13
	dw SpinnerChargeTileData_BlueField_GameBoy_14
	dw SpinnerChargeTileData_BlueField_GameBoy_15

SpinnerChargeTileData_BlueField_GameBoy_0: ; 0x1cb80
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_0_1
	dw SpinnerChargeTileData_BlueField_GameBoy_0_2

SpinnerChargeTileData_BlueField_GameBoy_1: ; 0x1cb85
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_1_1
	dw SpinnerChargeTileData_BlueField_GameBoy_1_2

SpinnerChargeTileData_BlueField_GameBoy_2: ; 0x1cb8a
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_2_1
	dw SpinnerChargeTileData_BlueField_GameBoy_2_2

SpinnerChargeTileData_BlueField_GameBoy_3: ; 0x1cb8f
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_3_1
	dw SpinnerChargeTileData_BlueField_GameBoy_3_2

SpinnerChargeTileData_BlueField_GameBoy_4: ; 0x1cb94
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_4_1
	dw SpinnerChargeTileData_BlueField_GameBoy_4_2

SpinnerChargeTileData_BlueField_GameBoy_5: ; 0x1cb99
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_5_1
	dw SpinnerChargeTileData_BlueField_GameBoy_5_2

SpinnerChargeTileData_BlueField_GameBoy_6: ; 0x1cb9e
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_6_1
	dw SpinnerChargeTileData_BlueField_GameBoy_6_2

SpinnerChargeTileData_BlueField_GameBoy_7: ; 0x1cba3
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_7_1
	dw SpinnerChargeTileData_BlueField_GameBoy_7_2

SpinnerChargeTileData_BlueField_GameBoy_8: ; 0x1cba8
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_8_1
	dw SpinnerChargeTileData_BlueField_GameBoy_8_2

SpinnerChargeTileData_BlueField_GameBoy_9: ; 0x1cbad
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_9_1
	dw SpinnerChargeTileData_BlueField_GameBoy_9_2

SpinnerChargeTileData_BlueField_GameBoy_10: ; 0x1cbb2
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_10_1
	dw SpinnerChargeTileData_BlueField_GameBoy_10_2

SpinnerChargeTileData_BlueField_GameBoy_11: ; 0x1cbb7
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_11_1
	dw SpinnerChargeTileData_BlueField_GameBoy_11_2

SpinnerChargeTileData_BlueField_GameBoy_12: ; 0x1cbbc
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_12_1
	dw SpinnerChargeTileData_BlueField_GameBoy_12_2

SpinnerChargeTileData_BlueField_GameBoy_13: ; 0x1cbc1
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_13_1
	dw SpinnerChargeTileData_BlueField_GameBoy_13_2

SpinnerChargeTileData_BlueField_GameBoy_14: ; 0x1cbc6
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_14_1
	dw SpinnerChargeTileData_BlueField_GameBoy_14_2

SpinnerChargeTileData_BlueField_GameBoy_15: ; 0x1cbcb
	db $02
	dw SpinnerChargeTileData_BlueField_GameBoy_15_1
	dw SpinnerChargeTileData_BlueField_GameBoy_15_2

SpinnerChargeTileData_BlueField_GameBoy_0_1: ; 0xcbd0
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageBlueFieldTopBaseGameBoyGfx + $c20
	db Bank(StageBlueFieldTopBaseGameBoyGfx)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_0_2: ; 0xcbda
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageBlueFieldTopBaseGameBoyGfx + $c40
	db Bank(StageBlueFieldTopBaseGameBoyGfx)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_1_1: ; 0xcbe4
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1800
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_1_2: ; 0xcbee
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1820
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_2_1: ; 0xcbf8
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1840
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_2_2: ; 0xcc02
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1860
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_3_1: ; 0xcc0c
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1880
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_3_2: ; 0xcc16
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $18A0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_4_1: ; 0xcc20
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $18C0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_4_2: ; 0xcc2a
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $18E0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_5_1: ; 0xcc34
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1900
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_5_2: ; 0xcc3e
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1920
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_6_1: ; 0xcc48
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1940
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_6_2: ; 0xcc52
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1960
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_7_1: ; 0xcc5c
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1980
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_7_2: ; 0xcc66
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $19A0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_8_1: ; 0xcc70
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $19C0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_8_2: ; 0xcc7a
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $19E0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_9_1: ; 0xcc84
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1A00
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_9_2: ; 0xcc8e
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1A20
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_10_1: ; 0xcc98
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1A40
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_10_2: ; 0xcca2
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1A60
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_11_1: ; 0xccac
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1A80
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_11_2: ; 0xccb6
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1AA0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_12_1: ; 0xccc0
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1AC0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_12_2: ; 0xccca
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1AE0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_13_1: ; 0xccd4
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1B00
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_13_2: ; 0xccde
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1B20
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_14_1: ; 0xcce8
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1B40
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_14_2: ; 0xccf2
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1B60
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_15_1: ; 0xccfc
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6C
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1B80
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoy_15_2: ; 0xcd06
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $6E
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $1BA0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileDataPointers_BlueField_GameBoyColor:
	dw SpinnerChargeTileData_BlueField_GameBoyColor_0
	dw SpinnerChargeTileData_BlueField_GameBoyColor_1
	dw SpinnerChargeTileData_BlueField_GameBoyColor_2
	dw SpinnerChargeTileData_BlueField_GameBoyColor_3
	dw SpinnerChargeTileData_BlueField_GameBoyColor_4
	dw SpinnerChargeTileData_BlueField_GameBoyColor_5
	dw SpinnerChargeTileData_BlueField_GameBoyColor_6
	dw SpinnerChargeTileData_BlueField_GameBoyColor_7
	dw SpinnerChargeTileData_BlueField_GameBoyColor_8
	dw SpinnerChargeTileData_BlueField_GameBoyColor_9
	dw SpinnerChargeTileData_BlueField_GameBoyColor_10
	dw SpinnerChargeTileData_BlueField_GameBoyColor_11
	dw SpinnerChargeTileData_BlueField_GameBoyColor_12
	dw SpinnerChargeTileData_BlueField_GameBoyColor_13
	dw SpinnerChargeTileData_BlueField_GameBoyColor_14
	dw SpinnerChargeTileData_BlueField_GameBoyColor_15

SpinnerChargeTileData_BlueField_GameBoyColor_0: ; 0x1cd30
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_0_1

SpinnerChargeTileData_BlueField_GameBoyColor_1: ; 0x1cd33
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_1_1

SpinnerChargeTileData_BlueField_GameBoyColor_2: ; 0x1cd36
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_2_1

SpinnerChargeTileData_BlueField_GameBoyColor_3: ; 0x1cd39
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_3_1

SpinnerChargeTileData_BlueField_GameBoyColor_4: ; 0x1cd3c
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_4_1

SpinnerChargeTileData_BlueField_GameBoyColor_5: ; 0x1cd3f
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_5_1

SpinnerChargeTileData_BlueField_GameBoyColor_6: ; 0x1cd42
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_6_1

SpinnerChargeTileData_BlueField_GameBoyColor_7: ; 0x1cd45
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_7_1

SpinnerChargeTileData_BlueField_GameBoyColor_8: ; 0x1cd48
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_8_1

SpinnerChargeTileData_BlueField_GameBoyColor_9: ; 0x1cd4b
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_9_1

SpinnerChargeTileData_BlueField_GameBoyColor_10: ; 0x1cd4e
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_10_1

SpinnerChargeTileData_BlueField_GameBoyColor_11: ; 0x1cd51
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_11_1

SpinnerChargeTileData_BlueField_GameBoyColor_12: ; 0x1cd54
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_12_1

SpinnerChargeTileData_BlueField_GameBoyColor_13: ; 0x1cd57
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_13_1

SpinnerChargeTileData_BlueField_GameBoyColor_14: ; 0x1cd5a
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_14_1

SpinnerChargeTileData_BlueField_GameBoyColor_15: ; 0x1cd5d
	db $01
	dw SpinnerChargeTileData_BlueField_GameBoyColor_15_1

SpinnerChargeTileData_BlueField_GameBoyColor_0_1: ; 0x1cd60
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $4A, $4B

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_1_1: ; 0x1cd6e
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $4C, $4D

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_2_1: ; 0x1cd7c
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $4E, $4F

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_3_1: ; 0x1cd8a
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $50, $51

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_4_1: ; 0x1cd98
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $52, $53

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_5_1: ; 0x1cda6
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $54, $55

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_6_1: ; 0x1cdb4
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $56, $57

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_7_1: ; 0x1cdc2
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_8_1: ; 0x1cdd0
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $48, $49

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_9_1: ; 0x1cdde
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $5C, $5D

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_10_1: ; 0x1cdec
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $5E, $5F

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_11_1: ; 0x1cdfa
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $60, $61

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_12_1: ; 0x1ce08
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $62, $63

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_13_1: ; 0x1ce16
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $64, $65

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_14_1: ; 0x1ce24
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $66, $67

	db $02 ; number of tiles
	dw vBGMap + $163
	db $58, $59

	db $00 ; terminator

SpinnerChargeTileData_BlueField_GameBoyColor_15_1: ; 0x1ce32
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $143
	db $68, $69

	db $02 ; number of tiles
	dw vBGMap + $163
	db $6A, $6B

	db $00 ; terminator
