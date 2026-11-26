;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Linux)
;--------------------------------------------------------
	.module graphics
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl b___func_objects_palette
	.globl ___func_objects_palette
	.globl b___func_objects_tiles
	.globl ___func_objects_tiles
	.globl b___func_digit_level_palette
	.globl ___func_digit_level_palette
	.globl b___func_digits_palette
	.globl ___func_digits_palette
	.globl b___func_digits_tiles
	.globl ___func_digits_tiles
	.globl b___func_level_palette
	.globl ___func_level_palette
	.globl b___func_level_tilemap
	.globl ___func_level_tilemap
	.globl b___func_level_tiles
	.globl ___func_level_tiles
	.globl b___func_title_fade_in_palettes
	.globl ___func_title_fade_in_palettes
	.globl b___func_title_palette
	.globl ___func_title_palette
	.globl b___func_title_tilemap
	.globl ___func_title_tilemap
	.globl b___func_title_tiles
	.globl ___func_title_tiles
	.globl b___func_splash_fade_out_palettes
	.globl ___func_splash_fade_out_palettes
	.globl b___func_splash_palette
	.globl ___func_splash_palette
	.globl b___func_splash_attributes
	.globl ___func_splash_attributes
	.globl b___func_splash_tilemap
	.globl ___func_splash_tilemap
	.globl b___func_splash_tiles
	.globl ___func_splash_tiles
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;src/graphics.c:4: INCBIN(splash_tiles, "assets/splash.2bpp")
;	---------------------------------
; Function __func_splash_tiles
; ---------------------------------
	b___func_splash_tiles	= 0
___func_splash_tiles::
_splash_tiles::
1$:
	.incbin "assets/splash.2bpp" 
2$:
	___size_splash_tiles = (2$-1$) 
	.globl ___size_splash_tiles 
	.local b___func_splash_tiles 
	___bank_splash_tiles = b___func_splash_tiles 
	.globl ___bank_splash_tiles 
;src/graphics.c:5: INCBIN(splash_tilemap, "assets/splash.tilemap")
;	---------------------------------
; Function __func_splash_tilemap
; ---------------------------------
	b___func_splash_tilemap	= 0
___func_splash_tilemap::
_splash_tilemap::
1$:
	.incbin "assets/splash.tilemap" 
2$:
	___size_splash_tilemap = (2$-1$) 
	.globl ___size_splash_tilemap 
	.local b___func_splash_tilemap 
	___bank_splash_tilemap = b___func_splash_tilemap 
	.globl ___bank_splash_tilemap 
;src/graphics.c:6: INCBIN(splash_attributes, "assets/splash.attrmap")
;	---------------------------------
; Function __func_splash_attributes
; ---------------------------------
	b___func_splash_attributes	= 0
___func_splash_attributes::
_splash_attributes::
1$:
	.incbin "assets/splash.attrmap" 
2$:
	___size_splash_attributes = (2$-1$) 
	.globl ___size_splash_attributes 
	.local b___func_splash_attributes 
	___bank_splash_attributes = b___func_splash_attributes 
	.globl ___bank_splash_attributes 
;src/graphics.c:7: INCBIN(splash_palette, "assets/splash.pal")
;	---------------------------------
; Function __func_splash_palette
; ---------------------------------
	b___func_splash_palette	= 0
___func_splash_palette::
_splash_palette::
1$:
	.incbin "assets/splash.pal" 
2$:
	___size_splash_palette = (2$-1$) 
	.globl ___size_splash_palette 
	.local b___func_splash_palette 
	___bank_splash_palette = b___func_splash_palette 
	.globl ___bank_splash_palette 
;src/graphics.c:8: INCBIN(splash_fade_out_palettes, "assets/splash_fade_out_palettes.bin")
;	---------------------------------
; Function __func_splash_fade_out_palettes
; ---------------------------------
	b___func_splash_fade_out_palettes	= 0
___func_splash_fade_out_palettes::
_splash_fade_out_palettes::
1$:
	.incbin "assets/splash_fade_out_palettes.bin" 
2$:
	___size_splash_fade_out_palettes = (2$-1$) 
	.globl ___size_splash_fade_out_palettes 
	.local b___func_splash_fade_out_palettes 
	___bank_splash_fade_out_palettes = b___func_splash_fade_out_palettes 
	.globl ___bank_splash_fade_out_palettes 
;src/graphics.c:10: INCBIN(title_tiles, "assets/title.2bpp")
;	---------------------------------
; Function __func_title_tiles
; ---------------------------------
	b___func_title_tiles	= 0
___func_title_tiles::
_title_tiles::
1$:
	.incbin "assets/title.2bpp" 
2$:
	___size_title_tiles = (2$-1$) 
	.globl ___size_title_tiles 
	.local b___func_title_tiles 
	___bank_title_tiles = b___func_title_tiles 
	.globl ___bank_title_tiles 
;src/graphics.c:11: INCBIN(title_tilemap, "assets/title.tilemap")
;	---------------------------------
; Function __func_title_tilemap
; ---------------------------------
	b___func_title_tilemap	= 0
___func_title_tilemap::
_title_tilemap::
1$:
	.incbin "assets/title.tilemap" 
2$:
	___size_title_tilemap = (2$-1$) 
	.globl ___size_title_tilemap 
	.local b___func_title_tilemap 
	___bank_title_tilemap = b___func_title_tilemap 
	.globl ___bank_title_tilemap 
;src/graphics.c:12: INCBIN(title_palette, "assets/title.pal")
;	---------------------------------
; Function __func_title_palette
; ---------------------------------
	b___func_title_palette	= 0
___func_title_palette::
_title_palette::
1$:
	.incbin "assets/title.pal" 
2$:
	___size_title_palette = (2$-1$) 
	.globl ___size_title_palette 
	.local b___func_title_palette 
	___bank_title_palette = b___func_title_palette 
	.globl ___bank_title_palette 
;src/graphics.c:13: INCBIN(title_fade_in_palettes, "assets/title_fade_in_palettes.bin")
;	---------------------------------
; Function __func_title_fade_in_palettes
; ---------------------------------
	b___func_title_fade_in_palettes	= 0
___func_title_fade_in_palettes::
_title_fade_in_palettes::
1$:
	.incbin "assets/title_fade_in_palettes.bin" 
2$:
	___size_title_fade_in_palettes = (2$-1$) 
	.globl ___size_title_fade_in_palettes 
	.local b___func_title_fade_in_palettes 
	___bank_title_fade_in_palettes = b___func_title_fade_in_palettes 
	.globl ___bank_title_fade_in_palettes 
;src/graphics.c:15: INCBIN(level_tiles, "assets/level.2bpp")
;	---------------------------------
; Function __func_level_tiles
; ---------------------------------
	b___func_level_tiles	= 0
___func_level_tiles::
_level_tiles::
1$:
	.incbin "assets/level.2bpp" 
2$:
	___size_level_tiles = (2$-1$) 
	.globl ___size_level_tiles 
	.local b___func_level_tiles 
	___bank_level_tiles = b___func_level_tiles 
	.globl ___bank_level_tiles 
;src/graphics.c:16: INCBIN(level_tilemap, "assets/level.tilemap")
;	---------------------------------
; Function __func_level_tilemap
; ---------------------------------
	b___func_level_tilemap	= 0
___func_level_tilemap::
_level_tilemap::
1$:
	.incbin "assets/level.tilemap" 
2$:
	___size_level_tilemap = (2$-1$) 
	.globl ___size_level_tilemap 
	.local b___func_level_tilemap 
	___bank_level_tilemap = b___func_level_tilemap 
	.globl ___bank_level_tilemap 
;src/graphics.c:17: INCBIN(level_palette, "assets/level.pal")
;	---------------------------------
; Function __func_level_palette
; ---------------------------------
	b___func_level_palette	= 0
___func_level_palette::
_level_palette::
1$:
	.incbin "assets/level.pal" 
2$:
	___size_level_palette = (2$-1$) 
	.globl ___size_level_palette 
	.local b___func_level_palette 
	___bank_level_palette = b___func_level_palette 
	.globl ___bank_level_palette 
;src/graphics.c:19: INCBIN(digits_tiles, "assets/digits.2bpp")
;	---------------------------------
; Function __func_digits_tiles
; ---------------------------------
	b___func_digits_tiles	= 0
___func_digits_tiles::
_digits_tiles::
1$:
	.incbin "assets/digits.2bpp" 
2$:
	___size_digits_tiles = (2$-1$) 
	.globl ___size_digits_tiles 
	.local b___func_digits_tiles 
	___bank_digits_tiles = b___func_digits_tiles 
	.globl ___bank_digits_tiles 
;src/graphics.c:20: INCBIN(digits_palette, "assets/digits.pal")
;	---------------------------------
; Function __func_digits_palette
; ---------------------------------
	b___func_digits_palette	= 0
___func_digits_palette::
_digits_palette::
1$:
	.incbin "assets/digits.pal" 
2$:
	___size_digits_palette = (2$-1$) 
	.globl ___size_digits_palette 
	.local b___func_digits_palette 
	___bank_digits_palette = b___func_digits_palette 
	.globl ___bank_digits_palette 
;src/graphics.c:21: INCBIN(digit_level_palette, "assets/level_digit.pal")
;	---------------------------------
; Function __func_digit_level_palette
; ---------------------------------
	b___func_digit_level_palette	= 0
___func_digit_level_palette::
_digit_level_palette::
1$:
	.incbin "assets/level_digit.pal" 
2$:
	___size_digit_level_palette = (2$-1$) 
	.globl ___size_digit_level_palette 
	.local b___func_digit_level_palette 
	___bank_digit_level_palette = b___func_digit_level_palette 
	.globl ___bank_digit_level_palette 
;src/graphics.c:23: INCBIN(objects_tiles, "assets/objects.2bpp")
;	---------------------------------
; Function __func_objects_tiles
; ---------------------------------
	b___func_objects_tiles	= 0
___func_objects_tiles::
_objects_tiles::
1$:
	.incbin "assets/objects.2bpp" 
2$:
	___size_objects_tiles = (2$-1$) 
	.globl ___size_objects_tiles 
	.local b___func_objects_tiles 
	___bank_objects_tiles = b___func_objects_tiles 
	.globl ___bank_objects_tiles 
;src/graphics.c:24: INCBIN(objects_palette, "assets/objects.pal")
;	---------------------------------
; Function __func_objects_palette
; ---------------------------------
	b___func_objects_palette	= 0
___func_objects_palette::
_objects_palette::
1$:
	.incbin "assets/objects.pal" 
2$:
	___size_objects_palette = (2$-1$) 
	.globl ___size_objects_palette 
	.local b___func_objects_palette 
	___bank_objects_palette = b___func_objects_palette 
	.globl ___bank_objects_palette 
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
