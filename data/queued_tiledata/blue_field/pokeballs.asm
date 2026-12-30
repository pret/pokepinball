PokeballsTileDataPointers_BlueField:
	dw PokeballsTileData_BlueField_0
	dw PokeballsTileData_BlueField_1
	dw PokeballsTileData_BlueField_2
	dw PokeballsTileData_BlueField_3

PokeballsTileData_BlueField_0: ; 0x1f2c1
	db $06 ; total number of tiles

	db $06 ; number of tiles
	dw vBGMap + $107
	db $B0, $B1, $B0, $B1, $B0, $B1

	db $00 ; terminator

PokeballsTileData_BlueField_1: ; 0x1f2cc
	db $06 ; total number of tiles

	db $06 ; number of tiles
	dw vBGMap + $107
	db $AE, $AF, $B0, $B1, $B0, $B1

	db $00 ; terminator

PokeballsTileData_BlueField_2: ; 0x1f2d7
	db $06 ; total number of tiles

	db $06 ; number of tiles
	dw vBGMap + $107
	db $AE, $AF, $AE, $AF, $B0, $B1

	db $00 ; terminator

PokeballsTileData_BlueField_3: ; 0x1f2e2
	db $06 ; total number of tiles

	db $06 ; number of tiles
	dw vBGMap + $107
	db $AE, $AF, $AE, $AF, $AE, $AF

	db $00 ; terminator
