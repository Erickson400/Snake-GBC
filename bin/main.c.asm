;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Linux)
;--------------------------------------------------------
	.module main
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _level
	.globl _set_bkg_palette_entry
	.globl _set_bkg_palette
	.globl _vmemset
	.globl _set_tile_data
	.globl _vmemcpy
	.globl _set_bkg_tile_xy
	.globl _set_bkg_tiles
	.globl _display_off
	.globl _vsync
	.globl _joypad
	.globl _rand
	.globl _initrand
	.globl _objects_palette_id
	.globl _digit_level_palette_id
	.globl _digits_palette_id
	.globl _level_palette_id
	.globl _title_palette_id
	.globl _splash_palette_id_1
	.globl _splash_palette_id_0
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_title_is_start_visible_10001_173:
	.ds 1
_main_is_start_visible_60000_242:
	.ds 1
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
___EMU_PROFILER_INIT:
	.ds 2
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
;src/main.c:112: static bool is_start_visible = true;
	ld	hl, #_title_is_start_visible_10001_173
	ld	(hl), #0x01
;src/main.c:112: static bool is_start_visible = true;
	ld	hl, #_main_is_start_visible_60000_242
	ld	(hl), #0x01
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;src/main.c:14: static inline void load_tile_data(void) {
;	---------------------------------
; Function load_tile_data
; ---------------------------------
_load_tile_data:
;src/main.c:15: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/main.c:16: set_tile_data(0, INCBIN_SIZE(splash_tiles) / 16, splash_tiles, 128);
	ld	bc, #___size_splash_tiles
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	h, #0x80
	push	hl
	inc	sp
	ld	de, #_splash_tiles
	push	de
	ld	h, a
	ld	l, #0x00
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:17: set_tile_data(128, INCBIN_SIZE(title_tiles) / 16, title_tiles, 128);
	ld	bc, #___size_title_tiles
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	h, #0x80
	push	hl
	inc	sp
	ld	de, #_title_tiles
	push	de
	ld	h, a
	ld	l, #0x80
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:18: set_tile_data(0, INCBIN_SIZE(digits_tiles) / 16, digits_tiles, 0x90);
	ld	bc, #___size_digits_tiles
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	b, c
	ld	a, #0x90
	push	af
	inc	sp
	ld	de, #_digits_tiles
	push	de
	push	bc
	inc	sp
	xor	a, a
	push	af
	inc	sp
	call	_set_tile_data
	add	sp, #5
;src/main.c:19: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:20: set_tile_data(0, INCBIN_SIZE(level_tiles) / 16, level_tiles, 128);
	ld	de, #___size_level_tiles
	srl	d
	rr	e
	srl	d
	rr	e
	srl	d
	rr	e
	srl	d
	rr	e
	ld	a, e
	ld	h, #0x80
	push	hl
	inc	sp
	ld	de, #_level_tiles
	push	de
	ld	h, a
	ld	l, #0x00
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:21: set_tile_data(32, INCBIN_SIZE(objects_tiles) / 16, objects_tiles, 128);
	ld	de, #_objects_tiles
	ld	hl, #___size_objects_tiles
	srl	h
	rr	l
	srl	h
	rr	l
	srl	h
	rr	l
	srl	h
	rr	l
	ld	a, l
	ld	h, #0x80
	push	hl
	inc	sp
	push	de
	ld	h, a
	ld	l, #0x20
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:22: set_tile_data(128, INCBIN_SIZE(digits_tiles) / 16, digits_tiles, 128);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #_digits_tiles
	push	de
	ld	c, #0x80
	push	bc
	call	_set_tile_data
	add	sp, #5
;src/main.c:23: }
	ret
_splash_palette_id_0:
	.db #0x00	; 0
_splash_palette_id_1:
	.db #0x01	; 1
_title_palette_id:
	.db #0x02	; 2
_level_palette_id:
	.db #0x03	; 3
_digits_palette_id:
	.db #0x04	; 4
_digit_level_palette_id:
	.db #0x05	; 5
_objects_palette_id:
	.db #0x06	; 6
;src/main.c:25: static inline void load_palettes(void) {
;	---------------------------------
; Function load_palettes
; ---------------------------------
_load_palettes:
;src/main.c:26: set_bkg_palette(splash_palette_id_0, INCBIN_SIZE(splash_palette) / 8, (palette_color_t *)splash_palette);
	ld	bc, #___size_splash_palette
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	de, #_splash_palette
	push	de
	ld	h, a
	ld	l, #0x00
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:27: set_bkg_palette(title_palette_id, INCBIN_SIZE(title_palette) / 8, (palette_color_t *)title_palette);
	ld	bc, #___size_title_palette
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	de, #_title_palette
	push	de
	ld	h, a
	ld	l, #0x02
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:28: set_bkg_palette(level_palette_id, INCBIN_SIZE(level_palette) / 8, (palette_color_t *)level_palette);
	ld	bc, #___size_level_palette
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	de, #_level_palette
	push	de
	ld	h, a
	ld	l, #0x03
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:29: set_bkg_palette(digits_palette_id, INCBIN_SIZE(digits_palette) / 8, (palette_color_t *)digits_palette);
	ld	bc, #___size_digits_palette
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	de, #_digits_palette
	push	de
	ld	h, a
	ld	l, #0x04
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:30: set_bkg_palette(digit_level_palette_id, INCBIN_SIZE(digit_level_palette) / 8, (palette_color_t *)digit_level_palette);
	ld	bc, #___size_digit_level_palette
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	de, #_digit_level_palette
	push	de
	ld	h, a
	ld	l, #0x05
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:31: set_bkg_palette(objects_palette_id, INCBIN_SIZE(objects_palette) / 8, (palette_color_t *)objects_palette);
	ld	bc, #___size_objects_palette
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	ld	de, #_objects_palette
	push	de
	ld	h, a
	ld	l, #0x06
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:32: }
	ret
;src/main.c:34: static inline void load_splash_tilemap(void) {
;	---------------------------------
; Function load_splash_tilemap
; ---------------------------------
_load_splash_tilemap:
;src/main.c:35: SWITCH_TO_VRAM0;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/main.c:36: vmemset((void *)VRAM_TILEMAP0, 0xD, 1024);
	ld	de, #0x0400
	push	de
	ld	a, #0x0d
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/main.c:37: vmemcpy((void *)VRAM_TILEMAP0, splash_tilemap, INCBIN_SIZE(splash_tilemap));
	ld	de, #___size_splash_tilemap
	push	de
	ld	bc, #_splash_tilemap
	ld	de, #0x9800
	call	_vmemcpy
;src/main.c:38: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/main.c:39: vmemset((void *)VRAM_ATTRIBUTEMAP0, BKGF_BANK1, 1024);
	ld	de, #0x0400
	push	de
	ld	a, #0x08
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/main.c:40: vmemcpy((void *)VRAM_ATTRIBUTEMAP0, splash_attributes, INCBIN_SIZE(splash_attributes));
	ld	de, #___size_splash_attributes
	push	de
	ld	bc, #_splash_attributes
	ld	de, #0x9800
	call	_vmemcpy
;src/main.c:41: }
	ret
;src/main.c:43: static inline void load_title_tilemap(void) {
;	---------------------------------
; Function load_title_tilemap
; ---------------------------------
_load_title_tilemap:
;src/main.c:44: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:45: vmemset((void *)VRAM_TILEMAP1, 0, 1024);
	ld	de, #0x0400
	push	de
	xor	a, a
	push	af
	inc	sp
	ld	de, #0x9c00
	push	de
	call	_vmemset
	add	sp, #5
;src/main.c:46: DISPLAY_BKG_TILEMAP1;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x08
	ldh	(_LCDC_REG + 0), a
;src/main.c:47: set_bkg_tiles(0, 0, 20, 18, title_tilemap);
	ld	de, #_title_tilemap
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
;src/main.c:48: DISPLAY_BKG_TILEMAP0;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xf7
	ldh	(_LCDC_REG + 0), a
;src/main.c:49: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/main.c:50: vmemset((void *)VRAM_ATTRIBUTEMAP1, ATTRIBUTE_TILE_BANK1 | title_palette_id, 1024);
	ld	de, #0x0400
	push	de
	ld	a, #0x0a
	push	af
	inc	sp
	ld	de, #0x9c00
	push	de
	call	_vmemset
	add	sp, #5
;src/main.c:51: }
	ret
;src/main.c:53: static inline void fade_out_splash(void) {
;	---------------------------------
; Function fade_out_splash
; ---------------------------------
_fade_out_splash:
;src/main.c:54: vsync();
	call	_vsync
;src/main.c:55: DISPLAY_BKG_TILEDATA_BLOCKS01;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x10
	ldh	(_LCDC_REG + 0), a
;src/main.c:58: for (uint8_t i = 0; i < 120; i++) {
	ld	c, #0x00
00104$:
	ld	a, c
	sub	a, #0x78
	jr	NC, 00101$
;src/main.c:59: vsync();
	call	_vsync
;src/main.c:58: for (uint8_t i = 0; i < 120; i++) {
	inc	c
	jr	00104$
00101$:
;src/main.c:63: const palette_color_t * fade_out_palettes = splash_fade_out_palettes;
	ld	hl, #_splash_fade_out_palettes
;src/main.c:64: for (uint8_t i = 0; i < 60; i++) {
	ld	c, #0x00
00107$:
	ld	a, c
	sub	a, #0x3c
	ret	NC
;src/main.c:65: vsync();
	call	_vsync
;src/main.c:66: set_bkg_palette(0, 2, fade_out_palettes);
	push	hl
	push	bc
	push	hl
	ld	hl, #0x200
	push	hl
	call	_set_bkg_palette
	add	sp, #4
	pop	bc
	pop	hl
;src/main.c:67: fade_out_palettes += 8;
	ld	de, #0x0010
	add	hl, de
;src/main.c:64: for (uint8_t i = 0; i < 60; i++) {
	inc	c
;src/main.c:69: }
	jr	00107$
;src/main.c:71: static inline void fade_in_title(void) {
;	---------------------------------
; Function fade_in_title
; ---------------------------------
_fade_in_title:
;src/main.c:72: vsync();
	call	_vsync
;src/main.c:73: DISPLAY_BKG_TILEMAP1;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x08
	ldh	(_LCDC_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1461: SCX_REG=x, SCY_REG=y;
	xor	a, a
	ldh	(_SCX_REG + 0), a
	xor	a, a
	ldh	(_SCY_REG + 0), a
;src/main.c:78: set_bkg_palette(2, 1, black_palette);
	ld	de, #_fade_in_title_black_palette_10001_160
	push	de
	ld	hl, #0x102
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:81: const palette_color_t * fade_in_palettes = title_fade_in_palettes;
	ld	hl, #_title_fade_in_palettes
;src/main.c:82: for (uint8_t i = 0; i < 60; i++) {
	ld	c, #0x00
00104$:
	ld	a, c
	sub	a, #0x3c
	ret	NC
;src/main.c:83: vsync();
	call	_vsync
;src/main.c:84: set_bkg_palette(2, 1, fade_in_palettes);
	push	hl
	push	bc
	push	hl
	ld	hl, #0x102
	push	hl
	call	_set_bkg_palette
	add	sp, #4
	pop	bc
	pop	hl
;src/main.c:85: fade_in_palettes += 4;
	ld	de, #0x0008
	add	hl, de
;src/main.c:82: for (uint8_t i = 0; i < 60; i++) {
	inc	c
;src/main.c:87: }
	jr	00104$
_fade_in_title_black_palette_10001_160:
	.dw #0x0000
	.dw #0x0000
	.dw #0x0000
	.dw #0x0000
;src/main.c:89: static inline void title(void) {
;	---------------------------------
; Function title
; ---------------------------------
_title:
;src/main.c:91: ENABLE_RAM;
	ld	hl, #_rRAMG
	ld	(hl), #0x0a
;src/main.c:92: if (saved_data.signature != 0x10203040) {
	ld	hl, #_saved_data
	ld	a, (hl+)
	ld	c, a
	ld	a, (hl+)
	inc	hl
	ld	b, a
	ld	a, (hl-)
	ld	l, (hl)
	ld	h, a
	ld	a, c
	sub	a, #0x40
	jr	NZ, 00181$
	ld	a, b
	sub	a, #0x30
	jr	NZ, 00181$
	ld	a, l
	sub	a, #0x20
	jr	NZ, 00181$
	ld	a, h
	sub	a, #0x10
	jr	Z, 00102$
00181$:
;src/main.c:93: saved_data.signature = 0x10203040;
	ld	hl, #_saved_data
	ld	a, #0x40
	ld	(hl+), a
	ld	a, #0x30
	ld	(hl+), a
	ld	a, #0x20
	ld	(hl+), a
;src/main.c:94: saved_data.hiscore = 0;
	ld	a, #0x10
	ld	(hl+), a
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
00102$:
;src/main.c:96: vsync();
	call	_vsync
;src/main.c:97: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:98: DISPLAY_BKG_TILEDATA_BLOCKS21;  // Switch tile segment from splash-title to title-digits
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xef
	ldh	(_LCDC_REG + 0), a
;src/main.c:99: set_bkg_tile_xy(6, 17, (saved_data.hiscore >> 8) & 0xF);
	ld	hl, #(_saved_data + 4)
	ld	a, (hl+)
	ld	a, (hl)
	and	a, #0x0f
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:101: set_bkg_tile_xy(7, 17, (saved_data.hiscore >> 4) & 0xF);
	ld	hl, #(_saved_data + 4)
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, h
	and	a, #0x0f
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:103: set_bkg_tile_xy(8, 17, saved_data.hiscore & 0xF);
	ld	a, (#(_saved_data + 4) + 0)
	and	a, #0x0f
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:105: DISABLE_RAM;
	xor	a, a
	ld	(#_rRAMG),a
;src/main.c:107: for (uint8_t i = 0; i < 60; i++) {
	ld	c, #0x00
00117$:
	ld	a, c
	sub	a, #0x3c
	jr	NC, 00103$
;src/main.c:108: vsync();
	call	_vsync
;src/main.c:107: for (uint8_t i = 0; i < 60; i++) {
	inc	c
	jr	00117$
00103$:
;src/main.c:113: const palette_color_t * const original_color = (palette_color_t *)title_palette + 3;
;src/main.c:116: for (uint8_t i = 0; i < 30; i++) {
00129$:
	ld	c, #0x00
00120$:
	ld	a, c
	sub	a, #0x1e
	jr	NC, 00106$
;src/main.c:118: if (joypad() & J_START) {
	call	_joypad
	rlca
;src/main.c:119: return;
	ret	C
;src/main.c:121: vsync();
	call	_vsync
;src/main.c:116: for (uint8_t i = 0; i < 30; i++) {
	inc	c
	jr	00120$
00106$:
;src/main.c:124: if (is_start_visible) {
	ld	hl, #_title_is_start_visible_10001_173
	bit	0, (hl)
	jr	Z, 00108$
;src/main.c:125: set_bkg_palette_entry(title_palette_id, 3, RGB_WHITE);
	ld	de, #0x7fff
	push	de
	ld	hl, #0x302
	push	hl
	call	_set_bkg_palette_entry
	add	sp, #4
	jr	00109$
00108$:
;src/main.c:127: set_bkg_palette_entry(title_palette_id, 3, *original_color);
	ld	hl, #(_title_palette + 6)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	push	bc
	ld	hl, #0x302
	push	hl
	call	_set_bkg_palette_entry
	add	sp, #4
00109$:
;src/main.c:129: is_start_visible = !is_start_visible;
	ld	hl, #_title_is_start_visible_10001_173
	ld	a, (hl)
	xor	a, #0x01
	ld	(hl), a
;src/main.c:132: rand();
	call	_rand
;src/main.c:134: }
	jr	00129$
;src/main.c:136: void main(void)
;	---------------------------------
; Function main
; ---------------------------------
_main::
	dec	sp
	dec	sp
;src/main.c:138: initrand(12345);
	ld	de, #0x3039
	push	de
	call	_initrand
	pop	hl
;src/main.c:141: vsync();
	call	_vsync
;src/main.c:142: DISPLAY_OFF;
	call	_display_off
;src/main.c:15: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/main.c:16: set_tile_data(0, INCBIN_SIZE(splash_tiles) / 16, splash_tiles, 128);
	ld	bc, #_splash_tiles+0
	ld	hl, #___size_splash_tiles
	xor	a, a
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	ld	a, #0x80
	push	af
	inc	sp
	push	bc
	push	hl
	inc	sp
	xor	a, a
	push	af
	inc	sp
	call	_set_tile_data
	add	sp, #5
;src/main.c:17: set_tile_data(128, INCBIN_SIZE(title_tiles) / 16, title_tiles, 128);
	ld	bc, #_title_tiles+0
	ld	hl, #___size_title_tiles
	xor	a, a
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	ld	a, #0x80
	push	af
	inc	sp
	push	bc
	ld	l, #0x80
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:18: set_tile_data(0, INCBIN_SIZE(digits_tiles) / 16, digits_tiles, 0x90);
	ld	hl, #___size_digits_tiles
	xor	a, a
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	ld	c, h
	ld	a, #0x90
	push	af
	inc	sp
	ld	de, #_digits_tiles
	push	de
	ld	h, c
	ld	l, #0x00
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:19: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:20: set_tile_data(0, INCBIN_SIZE(level_tiles) / 16, level_tiles, 128);
	ld	hl, #___size_level_tiles
	xor	a, a
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #_level_tiles
	push	de
	push	hl
	inc	sp
	xor	a, a
	push	af
	inc	sp
	call	_set_tile_data
	add	sp, #5
;src/main.c:21: set_tile_data(32, INCBIN_SIZE(objects_tiles) / 16, objects_tiles, 128);
	ld	de, #_objects_tiles+0
	ld	hl, #___size_objects_tiles
	xor	a, a
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	add	hl, hl
	rla
	ld	a, #0x80
	push	af
	inc	sp
	push	de
	ld	l, #0x20
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:22: set_tile_data(128, INCBIN_SIZE(digits_tiles) / 16, digits_tiles, 128);
	ld	a, #0x80
	push	af
	inc	sp
	ld	de, #_digits_tiles
	push	de
	ld	h, c
	ld	l, #0x80
	push	hl
	call	_set_tile_data
	add	sp, #5
;src/main.c:26: set_bkg_palette(splash_palette_id_0, INCBIN_SIZE(splash_palette) / 8, (palette_color_t *)splash_palette);
	ld	bc, #_splash_palette+0
	ld	de, #___size_splash_palette+0
	srl	d
	rr	e
	srl	d
	rr	e
	srl	d
	rr	e
	ld	a, e
	push	bc
	ld	h, a
	ld	l, #0x00
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:27: set_bkg_palette(title_palette_id, INCBIN_SIZE(title_palette) / 8, (palette_color_t *)title_palette);
	ldhl	sp,	#0
	ld	(hl), #<(___size_title_palette)
	inc	hl
	ld	(hl), #>(___size_title_palette)
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	ld	a, (hl)
	ld	de, #_title_palette
	push	de
	ld	h, a
	ld	l, #0x02
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:28: set_bkg_palette(level_palette_id, INCBIN_SIZE(level_palette) / 8, (palette_color_t *)level_palette);
	ldhl	sp,	#0
	ld	(hl), #<(___size_level_palette)
	inc	hl
	ld	(hl), #>(___size_level_palette)
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	ld	a, (hl)
	ld	de, #_level_palette
	push	de
	ld	h, a
	ld	l, #0x03
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:29: set_bkg_palette(digits_palette_id, INCBIN_SIZE(digits_palette) / 8, (palette_color_t *)digits_palette);
	ldhl	sp,	#0
	ld	(hl), #<(___size_digits_palette)
	inc	hl
	ld	(hl), #>(___size_digits_palette)
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	ld	a, (hl)
	ld	de, #_digits_palette
	push	de
	ld	h, a
	ld	l, #0x04
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:30: set_bkg_palette(digit_level_palette_id, INCBIN_SIZE(digit_level_palette) / 8, (palette_color_t *)digit_level_palette);
	ldhl	sp,	#0
	ld	(hl), #<(___size_digit_level_palette)
	inc	hl
	ld	(hl), #>(___size_digit_level_palette)
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	ld	a, (hl)
	ld	de, #_digit_level_palette
	push	de
	ld	h, a
	ld	l, #0x05
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:31: set_bkg_palette(objects_palette_id, INCBIN_SIZE(objects_palette) / 8, (palette_color_t *)objects_palette);
	ldhl	sp,	#0
	ld	(hl), #<(___size_objects_palette)
	inc	hl
	ld	(hl), #>(___size_objects_palette)
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	inc	hl
	srl	(hl)
	dec	hl
	rr	(hl)
	ld	a, (hl)
	ld	de, #_objects_palette
	push	de
	ld	h, a
	ld	l, #0x06
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:35: SWITCH_TO_VRAM0;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/main.c:36: vmemset((void *)VRAM_TILEMAP0, 0xD, 1024);
	ld	de, #0x0400
	push	de
	ld	a, #0x0d
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/main.c:37: vmemcpy((void *)VRAM_TILEMAP0, splash_tilemap, INCBIN_SIZE(splash_tilemap));
	ld	de, #___size_splash_tilemap
	push	de
	ld	bc, #_splash_tilemap
	ld	de, #0x9800
	call	_vmemcpy
;src/main.c:38: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/main.c:39: vmemset((void *)VRAM_ATTRIBUTEMAP0, BKGF_BANK1, 1024);
	ld	de, #0x0400
	push	de
	ld	a, #0x08
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/main.c:40: vmemcpy((void *)VRAM_ATTRIBUTEMAP0, splash_attributes, INCBIN_SIZE(splash_attributes));
	ld	de, #___size_splash_attributes
	push	de
	ld	bc, #_splash_attributes
	ld	de, #0x9800
	call	_vmemcpy
;src/main.c:44: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:45: vmemset((void *)VRAM_TILEMAP1, 0, 1024);
	ld	de, #0x0400
	push	de
	xor	a, a
	push	af
	inc	sp
	ld	de, #0x9c00
	push	de
	call	_vmemset
	add	sp, #5
;src/main.c:46: DISPLAY_BKG_TILEMAP1;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x08
	ldh	(_LCDC_REG + 0), a
;src/main.c:47: set_bkg_tiles(0, 0, 20, 18, title_tilemap);
	ld	de, #_title_tilemap
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
;src/main.c:48: DISPLAY_BKG_TILEMAP0;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xf7
	ldh	(_LCDC_REG + 0), a
;src/main.c:49: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/main.c:50: vmemset((void *)VRAM_ATTRIBUTEMAP1, ATTRIBUTE_TILE_BANK1 | title_palette_id, 1024);
	ld	de, #0x0400
	push	de
	ld	a, #0x0a
	push	af
	inc	sp
	ld	de, #0x9c00
	push	de
	call	_vmemset
	add	sp, #5
;/home/eric/bin/gbdk/include/gb/gb.h:1461: SCX_REG=x, SCY_REG=y;
	ld	a, #0xe7
	ldh	(_SCX_REG + 0), a
	ld	a, #0xc9
	ldh	(_SCY_REG + 0), a
;src/main.c:148: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
;src/main.c:54: vsync();
	call	_vsync
;src/main.c:55: DISPLAY_BKG_TILEDATA_BLOCKS01;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x10
	ldh	(_LCDC_REG + 0), a
;src/main.c:58: for (uint8_t i = 0; i < 120; i++) {
	ld	c, #0x00
00132$:
	ld	a, c
	sub	a, #0x78
	jr	NC, 00109$
;src/main.c:59: vsync();
	call	_vsync
;src/main.c:58: for (uint8_t i = 0; i < 120; i++) {
	inc	c
	jr	00132$
00109$:
;src/main.c:63: const palette_color_t * fade_out_palettes = splash_fade_out_palettes;
	ld	hl, #_splash_fade_out_palettes
;src/main.c:64: for (uint8_t i = 0; i < 60; i++) {
	ld	c, #0x00
00135$:
	ld	a, c
	sub	a, #0x3c
	jr	NC, 00102$
;src/main.c:65: vsync();
	call	_vsync
;src/main.c:66: set_bkg_palette(0, 2, fade_out_palettes);
	push	hl
	push	bc
	push	hl
	ld	hl, #0x200
	push	hl
	call	_set_bkg_palette
	add	sp, #4
	pop	bc
	pop	hl
;src/main.c:67: fade_out_palettes += 8;
	ld	de, #0x0010
	add	hl, de
;src/main.c:64: for (uint8_t i = 0; i < 60; i++) {
	inc	c
	jr	00135$
;src/main.c:151: while (true) {
00102$:
;src/main.c:72: vsync();
	call	_vsync
;src/main.c:73: DISPLAY_BKG_TILEMAP1;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x08
	ldh	(_LCDC_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1461: SCX_REG=x, SCY_REG=y;
	xor	a, a
	ldh	(_SCX_REG + 0), a
	xor	a, a
	ldh	(_SCY_REG + 0), a
;src/main.c:78: set_bkg_palette(2, 1, black_palette);
	ld	de, #_main_black_palette_60000_223
	push	de
	ld	hl, #0x102
	push	hl
	call	_set_bkg_palette
	add	sp, #4
;src/main.c:81: const palette_color_t * fade_in_palettes = title_fade_in_palettes;
	ld	hl, #_title_fade_in_palettes
;src/main.c:82: for (uint8_t i = 0; i < 60; i++) {
	ld	c, #0x00
00138$:
	ld	a, c
	sub	a, #0x3c
	jr	NC, 00114$
;src/main.c:83: vsync();
	call	_vsync
;src/main.c:84: set_bkg_palette(2, 1, fade_in_palettes);
	push	hl
	push	bc
	push	hl
	ld	hl, #0x102
	push	hl
	call	_set_bkg_palette
	add	sp, #4
	pop	bc
	pop	hl
;src/main.c:85: fade_in_palettes += 4;
	ld	de, #0x0008
	add	hl, de
;src/main.c:82: for (uint8_t i = 0; i < 60; i++) {
	inc	c
	jr	00138$
;src/main.c:152: fade_in_title();
00114$:
;src/main.c:91: ENABLE_RAM;
	ld	hl, #_rRAMG
	ld	(hl), #0x0a
;src/main.c:92: if (saved_data.signature != 0x10203040) {
	ld	hl, #_saved_data
	ld	a, (hl+)
	ld	c, a
	ld	a, (hl+)
	inc	hl
	ld	b, a
	ld	a, (hl-)
	ld	l, (hl)
	ld	h, a
	ld	a, c
	sub	a, #0x40
	jr	NZ, 00257$
	ld	a, b
	sub	a, #0x30
	jr	NZ, 00257$
	ld	a, l
	sub	a, #0x20
	jr	NZ, 00257$
	ld	a, h
	sub	a, #0x10
	jr	Z, 00116$
00257$:
;src/main.c:93: saved_data.signature = 0x10203040;
	ld	hl, #_saved_data
	ld	a, #0x40
	ld	(hl+), a
	ld	a, #0x30
	ld	(hl+), a
	ld	a, #0x20
	ld	(hl+), a
;src/main.c:94: saved_data.hiscore = 0;
	ld	a, #0x10
	ld	(hl+), a
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
00116$:
;src/main.c:96: vsync();
	call	_vsync
;src/main.c:97: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:98: DISPLAY_BKG_TILEDATA_BLOCKS21;  // Switch tile segment from splash-title to title-digits
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xef
	ldh	(_LCDC_REG + 0), a
;src/main.c:99: set_bkg_tile_xy(6, 17, (saved_data.hiscore >> 8) & 0xF);
	ld	hl, #(_saved_data + 4)
	ld	a, (hl+)
	ld	a, (hl)
	and	a, #0x0f
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:101: set_bkg_tile_xy(7, 17, (saved_data.hiscore >> 4) & 0xF);
	ld	hl, #(_saved_data + 4)
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, h
	and	a, #0x0f
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:103: set_bkg_tile_xy(8, 17, saved_data.hiscore & 0xF);
	ld	a, (#(_saved_data + 4) + 0)
	and	a, #0x0f
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	ld	a, #0x0c
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/main.c:105: DISABLE_RAM;
	xor	a, a
	ld	(#_rRAMG),a
;src/main.c:107: for (uint8_t i = 0; i < 60; i++) {
	ld	c, #0x00
00141$:
	ld	a, c
	sub	a, #0x3c
	jr	NC, 00120$
;src/main.c:108: vsync();
	call	_vsync
;src/main.c:107: for (uint8_t i = 0; i < 60; i++) {
	inc	c
	jr	00141$
00120$:
;src/main.c:113: const palette_color_t * const original_color = (palette_color_t *)title_palette + 3;
;src/main.c:116: for (uint8_t i = 0; i < 30; i++) {
00159$:
	ld	c, #0x00
00144$:
	ld	a, c
	sub	a, #0x1e
	jr	NC, 00124$
;src/main.c:118: if (joypad() & J_START) {
	call	_joypad
	rlca
	jr	C, 00130$
;src/main.c:121: vsync();
	call	_vsync
;src/main.c:116: for (uint8_t i = 0; i < 30; i++) {
	inc	c
	jr	00144$
00124$:
;src/main.c:124: if (is_start_visible) {
	ld	hl, #_main_is_start_visible_60000_242
	bit	0, (hl)
	jr	Z, 00126$
;src/main.c:125: set_bkg_palette_entry(title_palette_id, 3, RGB_WHITE);
	ld	de, #0x7fff
	push	de
	ld	hl, #0x302
	push	hl
	call	_set_bkg_palette_entry
	add	sp, #4
	jr	00127$
00126$:
;src/main.c:127: set_bkg_palette_entry(title_palette_id, 3, *original_color);
	ld	hl, #(_title_palette + 6)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	push	bc
	ld	hl, #0x302
	push	hl
	call	_set_bkg_palette_entry
	add	sp, #4
00127$:
;src/main.c:129: is_start_visible = !is_start_visible;
	ld	hl, #_main_is_start_visible_60000_242
	ld	a, (hl)
	xor	a, #0x01
	ld	(hl), a
;src/main.c:132: rand();
	call	_rand
	jr	00159$
;src/main.c:153: title();
00130$:
;src/main.c:154: level();
	call	_level
	jp	00102$
;src/main.c:156: }
	inc	sp
	inc	sp
	ret
_main_black_palette_60000_223:
	.dw #0x0000
	.dw #0x0000
	.dw #0x0000
	.dw #0x0000
	.area _CODE
	.area _INITIALIZER
__xinit____EMU_PROFILER_INIT:
	.dw _EMU_profiler_message
	.area _CABS (ABS)
