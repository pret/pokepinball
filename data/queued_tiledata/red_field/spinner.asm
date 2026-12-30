SpinnerChargeTileDataPointers_RedField_GameBoy:
	dw SpinnerChargeTileData_RedField_GameBoy_0
	dw SpinnerChargeTileData_RedField_GameBoy_1
	dw SpinnerChargeTileData_RedField_GameBoy_2
	dw SpinnerChargeTileData_RedField_GameBoy_3
	dw SpinnerChargeTileData_RedField_GameBoy_4
	dw SpinnerChargeTileData_RedField_GameBoy_5
	dw SpinnerChargeTileData_RedField_GameBoy_6
	dw SpinnerChargeTileData_RedField_GameBoy_7
	dw SpinnerChargeTileData_RedField_GameBoy_8
	dw SpinnerChargeTileData_RedField_GameBoy_9
	dw SpinnerChargeTileData_RedField_GameBoy_10
	dw SpinnerChargeTileData_RedField_GameBoy_11
	dw SpinnerChargeTileData_RedField_GameBoy_12
	dw SpinnerChargeTileData_RedField_GameBoy_13
	dw SpinnerChargeTileData_RedField_GameBoy_14
	dw SpinnerChargeTileData_RedField_GameBoy_15

SpinnerChargeTileData_RedField_GameBoy_0: ; 0x14f0b
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_0_1
	dw SpinnerChargeTileData_RedField_GameBoy_0_2

SpinnerChargeTileData_RedField_GameBoy_1: ; 0x14f10
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_1_1
	dw SpinnerChargeTileData_RedField_GameBoy_1_2

SpinnerChargeTileData_RedField_GameBoy_2: ; 0x14f15
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_2_1
	dw SpinnerChargeTileData_RedField_GameBoy_2_2

SpinnerChargeTileData_RedField_GameBoy_3: ; 0x14f1a
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_3_1
	dw SpinnerChargeTileData_RedField_GameBoy_3_2

SpinnerChargeTileData_RedField_GameBoy_4: ; 0x14f1f
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_4_1
	dw SpinnerChargeTileData_RedField_GameBoy_4_2

SpinnerChargeTileData_RedField_GameBoy_5: ; 0x14f24
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_5_1
	dw SpinnerChargeTileData_RedField_GameBoy_5_2

SpinnerChargeTileData_RedField_GameBoy_6: ; 0x14f29
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_6_1
	dw SpinnerChargeTileData_RedField_GameBoy_6_2

SpinnerChargeTileData_RedField_GameBoy_7: ; 0x14f2e
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_7_1
	dw SpinnerChargeTileData_RedField_GameBoy_7_2

SpinnerChargeTileData_RedField_GameBoy_8: ; 0x14f33
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_8_1
	dw SpinnerChargeTileData_RedField_GameBoy_8_2

SpinnerChargeTileData_RedField_GameBoy_9: ; 0x14f38
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_9_1
	dw SpinnerChargeTileData_RedField_GameBoy_9_2

SpinnerChargeTileData_RedField_GameBoy_10: ; 0x14f3d
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_10_1
	dw SpinnerChargeTileData_RedField_GameBoy_10_2

SpinnerChargeTileData_RedField_GameBoy_11: ; 0x14f42
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_11_1
	dw SpinnerChargeTileData_RedField_GameBoy_11_2

SpinnerChargeTileData_RedField_GameBoy_12: ; 0x14f47
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_12_1
	dw SpinnerChargeTileData_RedField_GameBoy_12_2

SpinnerChargeTileData_RedField_GameBoy_13: ; 0x14f4c
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_13_1
	dw SpinnerChargeTileData_RedField_GameBoy_13_2

SpinnerChargeTileData_RedField_GameBoy_14: ; 0x14f51
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_14_1
	dw SpinnerChargeTileData_RedField_GameBoy_14_2

SpinnerChargeTileData_RedField_GameBoy_15: ; 0x14f56
	db $02
	dw SpinnerChargeTileData_RedField_GameBoy_15_1
	dw SpinnerChargeTileData_RedField_GameBoy_15_2

SpinnerChargeTileData_RedField_GameBoy_0_1: ; 0x14f5b
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldTopBaseGameBoyGfx + $cb0
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_0_2: ; 0x14f65
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldTopBaseGameBoyGfx + $cd0
	db Bank(StageRedFieldTopBaseGameBoyGfx)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_1_1: ; 0x14f6f
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $AE0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_1_2: ; 0x14f79
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $B00
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_2_1: ; 0x14f83
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $B20
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_2_2: ; 0x14f8d
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $B40
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_3_1: ; 0x14f97
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $B60
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_3_2: ; 0x14fa1
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $B80
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_4_1: ; 0x14fab
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $BA0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_4_2: ; 0x14fb5
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $BC0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_5_1: ; 0x14fbf
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $BE0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_5_2: ; 0x14fc9
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $C00
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_6_1: ; 0x14fd3
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $C20
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_6_2: ; 0x14fdd
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $C40
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_7_1: ; 0x14fe7
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $C60
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_7_2: ; 0x14ff1
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $C80
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_8_1: ; 0x14ffb
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $CA0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_8_2: ; 0x15005
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $CC0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_9_1: ; 0x1500f
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $CE0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_9_2: ; 0x15019
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $D00
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_10_1: ; 0x15023
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $D20
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_10_2: ; 0x1502d
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $D40
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_11_1: ; 0x15037
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $D60
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_11_2: ; 0x15041
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $D80
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_12_1: ; 0x1504b
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $DA0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_12_2: ; 0x15055
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $DC0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_13_1: ; 0x1505f
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $DE0
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_13_2: ; 0x15069
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $E00
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_14_1: ; 0x15073
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $E20
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_14_2: ; 0x1507d
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $E40
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_15_1: ; 0x15087
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $75
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $E60
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoy_15_2: ; 0x15091
	dw LoadQueuedTiles
	db $20 ; total number of bytes
	db $02 ; number of tiles
	dw vTilesBG tile $77
	dw StageRedFieldBottomIndicatorsGfx_Gameboy + $E80
	db Bank(StageRedFieldBottomIndicatorsGfx_Gameboy)
	db $00 ; terminator

SpinnerChargeTileDataPointers_RedField_GameBoyColor:
	dw SpinnerChargeTileData_RedField_GameBoyColor_0
	dw SpinnerChargeTileData_RedField_GameBoyColor_1
	dw SpinnerChargeTileData_RedField_GameBoyColor_2
	dw SpinnerChargeTileData_RedField_GameBoyColor_3
	dw SpinnerChargeTileData_RedField_GameBoyColor_4
	dw SpinnerChargeTileData_RedField_GameBoyColor_5
	dw SpinnerChargeTileData_RedField_GameBoyColor_6
	dw SpinnerChargeTileData_RedField_GameBoyColor_7
	dw SpinnerChargeTileData_RedField_GameBoyColor_8
	dw SpinnerChargeTileData_RedField_GameBoyColor_9
	dw SpinnerChargeTileData_RedField_GameBoyColor_10
	dw SpinnerChargeTileData_RedField_GameBoyColor_11
	dw SpinnerChargeTileData_RedField_GameBoyColor_12
	dw SpinnerChargeTileData_RedField_GameBoyColor_13
	dw SpinnerChargeTileData_RedField_GameBoyColor_14
	dw SpinnerChargeTileData_RedField_GameBoyColor_15

SpinnerChargeTileData_RedField_GameBoyColor_0: ; 0x150bb
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_0_1

SpinnerChargeTileData_RedField_GameBoyColor_1: ; 0x150be
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_1_1

SpinnerChargeTileData_RedField_GameBoyColor_2: ; 0x150c1
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_2_1

SpinnerChargeTileData_RedField_GameBoyColor_3: ; 0x150c4
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_3_1

SpinnerChargeTileData_RedField_GameBoyColor_4: ; 0x150c7
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_4_1

SpinnerChargeTileData_RedField_GameBoyColor_5: ; 0x150ca
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_5_1

SpinnerChargeTileData_RedField_GameBoyColor_6: ; 0x150cd
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_6_1

SpinnerChargeTileData_RedField_GameBoyColor_7: ; 0x150d0
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_7_1

SpinnerChargeTileData_RedField_GameBoyColor_8: ; 0x150d3
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_8_1

SpinnerChargeTileData_RedField_GameBoyColor_9: ; 0x150d6
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_9_1

SpinnerChargeTileData_RedField_GameBoyColor_10: ; 0x150d9
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_10_1

SpinnerChargeTileData_RedField_GameBoyColor_11: ; 0x150dc
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_11_1

SpinnerChargeTileData_RedField_GameBoyColor_12: ; 0x150df
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_12_1

SpinnerChargeTileData_RedField_GameBoyColor_13: ; 0x150e2
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_13_1

SpinnerChargeTileData_RedField_GameBoyColor_14: ; 0x150e5
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_14_1

SpinnerChargeTileData_RedField_GameBoyColor_15: ; 0x150e8
	db $01
	dw SpinnerChargeTileData_RedField_GameBoyColor_15_1

SpinnerChargeTileData_RedField_GameBoyColor_0_1: ; 0x150eb
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $5E, $5F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_1_1: ; 0x150f9
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $60, $61

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_2_1: ; 0x15107
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $62, $63

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_3_1: ; 0x15115
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $64, $65

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_4_1: ; 0x15123
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $66, $67

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_5_1: ; 0x15131
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $68, $69

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_6_1: ; 0x1513f
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $6A, $6B

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_7_1: ; 0x1514d
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $6C, $6D

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_8_1: ; 0x1515b
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $5C, $5D

	db $02 ; number of tiles
	dw $992E
	db $6E, $6F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_9_1: ; 0x15169
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $70, $71

	db $02 ; number of tiles
	dw $992E
	db $6E, $6F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_10_1: ; 0x15177
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $72, $73

	db $02 ; number of tiles
	dw $992E
	db $6E, $6F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_11_1: ; 0x15185
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $74, $75

	db $02 ; number of tiles
	dw $992E
	db $6E, $6F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_12_1: ; 0x15193
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $76, $77

	db $02 ; number of tiles
	dw $992E
	db $6E, $6F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_13_1: ; 0x151a1
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $78, $79

	db $02 ; number of tiles
	dw $992E
	db $6E, $6F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_14_1: ; 0x151af
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $7A, $7B

	db $02 ; number of tiles
	dw $992E
	db $6E, $6F

	db $00 ; terminator

SpinnerChargeTileData_RedField_GameBoyColor_15_1: ; 0x151bd
	dw LoadQueuedTileIds
	db $04 ; total number of tiles

	db $02 ; number of tiles
	dw $990E
	db $7C, $7D

	db $02 ; number of tiles
	dw $992E
	db $7E, $7F

	db $00 ; terminator
