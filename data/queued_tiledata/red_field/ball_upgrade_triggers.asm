PinballUpgradeTriggerTileDataPointers_RedField_GameBoy_On:
	dw PinballUpgradeTriggerTileData_RedField_GameBoy_On_0
	dw PinballUpgradeTriggerTileData_RedField_GameBoy_On_1
	dw PinballUpgradeTriggerTileData_RedField_GameBoy_On_2

PinballUpgradeTriggerTileDataPointers_RedField_GameBoy_Off:
	dw PinballUpgradeTriggerTileData_RedField_GameBoy_Off_0
	dw PinballUpgradeTriggerTileData_RedField_GameBoy_Off_1
	dw PinballUpgradeTriggerTileData_RedField_GameBoy_Off_2

PinballUpgradeTriggerTileData_RedField_GameBoy_On_0: ; 0x1551d
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $E7
	db $ac

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoy_On_1: ; 0x15523
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $C9
	db $ad, $ae

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoy_On_2: ; 0x1552a
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $CC
	db $af

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoy_Off_0: ; 0x15530
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $E7
	db $66

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoy_Off_1: ; 0x15536
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $C9
	db $68, $69

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoy_Off_2: ; 0x1553d
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $CC
	db $6a

	db $00 ; terminator

PinballUpgradeTriggerTileDataPointers_RedField_GameBoyColor_On:
	dw PinballUpgradeTriggerTileData_RedField_GameBoyColor_On_0
	dw PinballUpgradeTriggerTileData_RedField_GameBoyColor_On_1
	dw PinballUpgradeTriggerTileData_RedField_GameBoyColor_On_2

PinballUpgradeTriggerTileDataPointers_RedField_GameBoyColor_Off:
	dw PinballUpgradeTriggerTileData_RedField_GameBoyColor_Off_0
	dw PinballUpgradeTriggerTileData_RedField_GameBoyColor_Off_1
	dw PinballUpgradeTriggerTileData_RedField_GameBoyColor_Off_2

PinballUpgradeTriggerTileData_RedField_GameBoyColor_On_0: ; 0x1554f
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $e7
	db $3D

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoyColor_On_1: ; 0x15555
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $c9
	db $3F, $40

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoyColor_On_2: ; 0x1555c
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $cc
	db $41

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoyColor_Off_0: ; 0x15562
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $e7
	db $37

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoyColor_Off_1: ; 0x15568
	db $02 ; total number of tiles

	db $02 ; number of tiles
	dw vBGMap + $c9
	db $39, $3a

	db $00 ; terminator

PinballUpgradeTriggerTileData_RedField_GameBoyColor_Off_2: ; 0x1556F
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $cc
	db $3B

	db $00 ; terminator
