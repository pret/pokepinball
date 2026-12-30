PinballUpgradeTriggerTileDataPointers_BlueField_GameBoy_On:
	dw PinballUpgradeTriggerTileData_BlueField_GameBoy_On_0
	dw PinballUpgradeTriggerTileData_BlueField_GameBoy_On_1
	dw PinballUpgradeTriggerTileData_BlueField_GameBoy_On_2

PinballUpgradeTriggerTileDataPointers_BlueField_GameBoy_Off:
	dw PinballUpgradeTriggerTileData_BlueField_GameBoy_Off_0
	dw PinballUpgradeTriggerTileData_BlueField_GameBoy_Off_1
	dw PinballUpgradeTriggerTileData_BlueField_GameBoy_Off_2

PinballUpgradeTriggerTileData_BlueField_GameBoy_On_0: ; 0x1e52c
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $86
	db $66, $67
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoy_On_1: ; 0x1e533
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $69
	db $66, $67
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoy_On_2: ; 0x1e53a
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $8C
	db $66, $67
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoy_Off_0: ; 0x1e541
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $86
	db $64, $65
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoy_Off_1: ; 0x1e548
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $69
	db $64, $65
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoy_Off_2: ; 0x1e54f
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $8C
	db $64, $65
	db $00

PinballUpgradeTriggerTileDataPointers_BlueField_GameBoyColor_On:
	dw PinballUpgradeTriggerTileData_BlueField_GameBoyColor_On_0
	dw PinballUpgradeTriggerTileData_BlueField_GameBoyColor_On_1
	dw PinballUpgradeTriggerTileData_BlueField_GameBoyColor_On_2

PinballUpgradeTriggerTileDataPointers_BlueField_GameBoyColor_Off:
	dw PinballUpgradeTriggerTileData_BlueField_GameBoyColor_Off_0
	dw PinballUpgradeTriggerTileData_BlueField_GameBoyColor_Off_1
	dw PinballUpgradeTriggerTileData_BlueField_GameBoyColor_Off_2

PinballUpgradeTriggerTileData_BlueField_GameBoyColor_On_0: ; 0x1e562
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $86
	db $43, $43
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoyColor_On_1: ; 0x1e569
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $69
	db $43, $43
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoyColor_On_2: ; 0x1e570
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $8C
	db $43, $43
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoyColor_Off_0: ; 0x1e577
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $86
	db $42, $42
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoyColor_Off_1: ; 0x1e57e
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $69
	db $42, $42
	db $00

PinballUpgradeTriggerTileData_BlueField_GameBoyColor_Off_2: ; 0x1e585
	db $02 ; total number of tiles
	db $02 ; number of tiles
	dw vBGMap + $8C
	db $42, $42
	db $00
