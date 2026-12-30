CAVELightTileDataPointers_BlueField_GameBoy_On:
	dw CAVELightTileData_BlueField_GameBoy_On_0
	dw CAVELightTileData_BlueField_GameBoy_On_1
	dw CAVELightTileData_BlueField_GameBoy_On_2
	dw CAVELightTileData_BlueField_GameBoy_On_3

CAVELightTileDataPointers_BlueField_GameBoy_Off:
	dw CAVELightTileData_BlueField_GameBoy_Off_0
	dw CAVELightTileData_BlueField_GameBoy_Off_1
	dw CAVELightTileData_BlueField_GameBoy_Off_2
	dw CAVELightTileData_BlueField_GameBoy_Off_3

CAVELightTileData_BlueField_GameBoy_On_0: ; 0x1e6e7
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $121
	db $5E

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoy_On_1: ; 0x1e6ed
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $123
	db $5E

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoy_On_2: ; 0x1e6f3
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $130
	db $60

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoy_On_3: ; 0x1e6f9
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $132
	db $60

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoy_Off_0: ; 0x1e6ff
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $121
	db $5D

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoy_Off_1: ; 0x1e705
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $123
	db $5D

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoy_Off_2: ; 0x1e70b
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $130
	db $5F

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoy_Off_3: ; 0x1e711
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $132
	db $5F

	db $00 ; terminator

CAVELightTileDataPointers_BlueField_GameBoyColor_On:
	dw CAVELightTileData_BlueField_GameBoyColor_On_0
	dw CAVELightTileData_BlueField_GameBoyColor_On_1
	dw CAVELightTileData_BlueField_GameBoyColor_On_2
	dw CAVELightTileData_BlueField_GameBoyColor_On_3

CAVELightTileDataPointers_BlueField_GameBoyColor_Off:
	dw CAVELightTileData_BlueField_GameBoyColor_Off_0
	dw CAVELightTileData_BlueField_GameBoyColor_Off_1
	dw CAVELightTileData_BlueField_GameBoyColor_Off_2
	dw CAVELightTileData_BlueField_GameBoyColor_Off_3

CAVELightTileData_BlueField_GameBoyColor_On_0: ; 0x1e727
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $121
	db $49

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoyColor_On_1: ; 0x1e72d
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $123
	db $4A

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoyColor_On_2: ; 0x1e733
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $130
	db $4B

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoyColor_On_3: ; 0x1e739
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $132
	db $4C

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoyColor_Off_0: ; 0x1e73f
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $121
	db $47

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoyColor_Off_1: ; 0x1e745
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $123
	db $48

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoyColor_Off_2: ; 0x1e74b
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $130
	db $7A

	db $00 ; terminator

CAVELightTileData_BlueField_GameBoyColor_Off_3: ; 0x1e751
	db $01 ; total number of tiles

	db $01 ; number of tiles
	dw vBGMap + $132
	db $7B

	db $00 ; terminator
