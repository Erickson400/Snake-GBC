;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Linux)
;--------------------------------------------------------
	.module level
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _vmemset
	.globl _set_bkg_tile_xy
	.globl _set_bkg_tiles
	.globl _get_bkg_xy_addr
	.globl _display_off
	.globl _vsync
	.globl _randw
	.globl _level
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area _HRAM
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
_score:
	.ds 2
_apple_position:
	.ds 2
_snake_list:
	.ds 602
_get_random_apple_position_y_10001_215:
	.ds 1
_get_random_apple_position_x_10001_215:
	.ds 1
_get_random_apple_position_tile_ptr_10001_215:
	.ds 2
_get_random_apple_position_tile_10001_215:
	.ds 1
_get_random_apple_position_empty_tiles_10001_215:
	.ds 602
_get_random_apple_position_random_tile_10002_232:
	.ds 2
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
___EMU_PROFILER_INIT:
	.ds 2
_direction:
	.ds 1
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
;src/level.c:159: static uint8_t y = 0;
;src/level.c:160: static uint8_t x = 0;
	xor	a, a
	ld	(#_get_random_apple_position_y_10001_215), a
	ld	(#_get_random_apple_position_x_10001_215),a
;src/level.c:193: static uint16_t random_tile = 0;
	xor	a, a
	ld	hl, #_get_random_apple_position_random_tile_10002_232
	ld	(hl+), a
	ld	(hl), a
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;src/level.c:61: static void update_score_digits(void) {
;	---------------------------------
; Function update_score_digits
; ---------------------------------
_update_score_digits:
;src/level.c:62: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:63: set_bkg_tile_xy(16, 17, ((score >> 8) & 0xF) + 128);
	ld	a, (_score + 1)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x10
	call	_set_bkg_tile_xy
;src/level.c:64: set_bkg_tile_xy(17, 17, ((score >> 4) & 0xF) + 128);
	ld	hl, #_score
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	srl	b
	rr	c
	ld	a, c
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	a,#0x11
	ld	e,a
	call	_set_bkg_tile_xy
;src/level.c:65: set_bkg_tile_xy(18, 17, (score & 0xF) + 128);
	ld	a, (_score)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x12
	call	_set_bkg_tile_xy
;src/level.c:66: }
	ret
;src/level.c:68: static void set_tile_to_empty(uint8_t x, uint8_t y) {
;	---------------------------------
; Function set_tile_to_empty
; ---------------------------------
_set_tile_to_empty:
	ld	d, a
;src/level.c:69: SWITCH_TO_VRAM0;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:70: set_bkg_tile_xy(x, y, EMPTY);
	push	de
	ld	a, #0x02
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:71: set_bkg_attribute_xy(x, y, level_palette_id);
	ld	a, (_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:71: set_bkg_attribute_xy(x, y, level_palette_id);
;src/level.c:72: }
	ret
;src/level.c:74: static void set_tile_to_apple(uint8_t x, uint8_t y) {
;	---------------------------------
; Function set_tile_to_apple
; ---------------------------------
_set_tile_to_apple:
	ld	d, a
;src/level.c:75: SWITCH_TO_VRAM0;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:76: set_bkg_tile_xy(x, y, APPLE);
	push	de
	ld	a, #0x20
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:77: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:77: set_bkg_attribute_xy(x, y, objects_palette_id);
;src/level.c:78: }
	ret
;src/level.c:80: static void set_tile_to_snake(uint8_t x, uint8_t y, const SnakeTileType snake_tile) {
;	---------------------------------
; Function set_tile_to_snake
; ---------------------------------
_set_tile_to_snake:
	ld	d, a
;src/level.c:81: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:82: switch (snake_tile) {
	ld	a, #0x0f
	ldhl	sp,	#2
	sub	a, (hl)
	jp	C, 00135$
	ld	c, (hl)
	ld	b, #0x00
	ld	hl, #00144$
	add	hl, bc
	add	hl, bc
	ld	c, (hl)
	inc	hl
	ld	h, (hl)
	ld	l, c
	jp	(hl)
00144$:
	.dw	00101$
	.dw	00102$
	.dw	00103$
	.dw	00104$
	.dw	00105$
	.dw	00106$
	.dw	00107$
	.dw	00108$
	.dw	00109$
	.dw	00110$
	.dw	00111$
	.dw	00112$
	.dw	00113$
	.dw	00114$
	.dw	00115$
	.dw	00116$
;src/level.c:83: case HEAD_RIGHT:
00101$:
;src/level.c:84: set_bkg_tile_xy(x, y, HEAD_H);
	push	de
	ld	a, #0x21
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:85: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:86: break;
	jp	00135$
;src/level.c:87: case HEAD_DOWN:
00102$:
;src/level.c:88: set_bkg_tile_xy(x, y, HEAD_V);
	push	de
	ld	a, #0x22
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:89: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:90: break;
	jp	00135$
;src/level.c:91: case HEAD_LEFT:
00103$:
;src/level.c:92: set_bkg_tile_xy(x, y, HEAD_H);
	push	de
	ld	a, #0x21
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:93: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x20
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:94: break;
	jp	00135$
;src/level.c:95: case HEAD_UP:
00104$:
;src/level.c:96: set_bkg_tile_xy(x, y, HEAD_V);
	push	de
	ld	a, #0x22
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:97: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x40
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:98: break;
	jp	00135$
;src/level.c:100: case TAIL_RIGHT:
00105$:
;src/level.c:101: set_bkg_tile_xy(x, y, TAIL_H);
	push	de
	ld	a, #0x23
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:102: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:103: break;
	jp	00135$
;src/level.c:104: case TAIL_DOWN:
00106$:
;src/level.c:105: set_bkg_tile_xy(x, y, TAIL_V);
	push	de
	ld	a, #0x24
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:106: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:107: break;
	jp	00135$
;src/level.c:108: case TAIL_LEFT:
00107$:
;src/level.c:109: set_bkg_tile_xy(x, y, TAIL_H);
	push	de
	ld	a, #0x23
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:110: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x20
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:111: break;
	jp	00135$
;src/level.c:112: case TAIL_UP:
00108$:
;src/level.c:113: set_bkg_tile_xy(x, y, TAIL_V);
	push	de
	ld	a, #0x24
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:114: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x40
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:115: break;
	jp	00135$
;src/level.c:117: case BODY_RIGHT:
00109$:
;src/level.c:118: set_bkg_tile_xy(x, y, BODY_H);
	push	de
	ld	a, #0x25
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:119: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:120: break;
	jp	00135$
;src/level.c:121: case BODY_DOWN:
00110$:
;src/level.c:122: set_bkg_tile_xy(x, y, BODY_V);
	push	de
	ld	a, #0x26
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:123: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:124: break;
	jp	00135$
;src/level.c:125: case BODY_LEFT:
00111$:
;src/level.c:126: set_bkg_tile_xy(x, y, BODY_H);
	push	de
	ld	a, #0x25
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:127: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x20
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:128: break;
	jp	00135$
;src/level.c:129: case BODY_UP:
00112$:
;src/level.c:130: set_bkg_tile_xy(x, y, BODY_V);
	push	de
	ld	a, #0x26
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:131: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x40
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:132: break;
	jr	00135$
;src/level.c:134: case CORNER_LU:
00113$:
;src/level.c:135: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:136: set_bkg_attribute_xy(x, y, objects_palette_id);
	ld	a, (_objects_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:137: break;
	jr	00135$
;src/level.c:138: case CORNER_UR:
00114$:
;src/level.c:139: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:140: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x20
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:141: break;
	jr	00135$
;src/level.c:142: case CORNER_RD:
00115$:
;src/level.c:143: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:144: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | ATTRIBUTE_FLIPY | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x60
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:145: break;
	jr	00135$
;src/level.c:146: case CORNER_DL:
00116$:
;src/level.c:147: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:148: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
	ld	a, (_objects_palette_id)
	or	a, #0x40
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:152: }
00135$:
;src/level.c:153: }
	pop	hl
	inc	sp
	jp	(hl)
;src/level.c:155: static void get_random_apple_position(void) {
;	---------------------------------
; Function get_random_apple_position
; ---------------------------------
_get_random_apple_position:
;src/level.c:156: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:157: DISPLAY_BKG_TILEMAP0;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xf7
	ldh	(_LCDC_REG + 0), a
;src/level.c:164: empty_tiles.pointer = empty_tiles.data;
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	(hl), #<(_get_random_apple_position_empty_tiles_10001_215)
	inc	hl
	ld	(hl), #>(_get_random_apple_position_empty_tiles_10001_215)
;src/level.c:167: if (rLCDC & LCDCF_ON) {
	ldh	a, (_LCDC_REG + 0)
	rlca
	jr	NC, 00113$
00119$:
;src/level.c:170: for (; y < 20; y++) {
	ld	a, (#_get_random_apple_position_y_10001_215)
	sub	a, #0x14
	jp	NC, 00114$
00116$:
;src/level.c:171: for (; x < 17; x++) {
	ld	hl, #_get_random_apple_position_x_10001_215
	ld	a, (hl)
	sub	a, #0x11
	jr	NC, 00120$
;src/level.c:172: tile_ptr = get_bkg_xy_addr(x, y);
	ld	a, (_get_random_apple_position_y_10001_215)
	ld	e, a
	ld	a, (hl)
	call	_get_bkg_xy_addr
	ld	hl, #_get_random_apple_position_tile_ptr_10001_215
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:173: while(!IS_IN_HBLANK) {}
00101$:
	ldh	a, (_STAT_REG + 0)
	and	a, #0x03
	jr	NZ, 00101$
;src/level.c:174: tile = *tile_ptr;
	ld	a, (_get_random_apple_position_tile_ptr_10001_215)
	ld	hl, #_get_random_apple_position_tile_ptr_10001_215 + 1
	ld	h, (hl)
	ld	l, a
	ld	a, (hl)
	ld	(#_get_random_apple_position_tile_10001_215),a
;src/level.c:176: if (tile == EMPTY) {
	ld	a, (#_get_random_apple_position_tile_10001_215)
	sub	a, #0x02
	jr	NZ, 00117$
;src/level.c:177: *empty_tiles.pointer = (uint16_t)tile_ptr;
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	a, (_get_random_apple_position_tile_ptr_10001_215)
	ld	e, a
	ld	hl, #_get_random_apple_position_tile_ptr_10001_215 + 1
	ld	d, (hl)
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/level.c:178: empty_tiles.pointer++;
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
00117$:
;src/level.c:171: for (; x < 17; x++) {
	ld	hl, #_get_random_apple_position_x_10001_215
	inc	(hl)
	jr	00116$
00120$:
;src/level.c:170: for (; y < 20; y++) {
	ld	hl, #_get_random_apple_position_y_10001_215
	inc	(hl)
	jr	00119$
00113$:
;src/level.c:183: for (y = 0; y < 17; y++) {
	xor	a, a
	ld	(#_get_random_apple_position_y_10001_215),a
00123$:
;src/level.c:184: for (x = 0; x < 20; x++) {
	xor	a, a
	ld	(#_get_random_apple_position_x_10001_215),a
00121$:
;src/level.c:185: tile_ptr = get_bkg_xy_addr(x, y);
	ld	a, (_get_random_apple_position_y_10001_215)
	ld	e, a
	ld	a, (_get_random_apple_position_x_10001_215)
	call	_get_bkg_xy_addr
	ld	hl, #_get_random_apple_position_tile_ptr_10001_215
	ld	a, c
	ld	(hl+), a
;src/level.c:186: if (*tile_ptr == EMPTY) {
	ld	a, b
	ld	(hl-), a
	ld	l, (hl)
	ld	a, (_get_random_apple_position_tile_ptr_10001_215 + 1)
	ld	h, a
	ld	a, (hl)
	sub	a, #0x02
	jr	NZ, 00122$
;src/level.c:187: *empty_tiles.pointer = (uint16_t)tile_ptr;
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	a, (_get_random_apple_position_tile_ptr_10001_215)
	ld	e, a
	ld	hl, #_get_random_apple_position_tile_ptr_10001_215 + 1
	ld	d, (hl)
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/level.c:188: empty_tiles.pointer++;
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
00122$:
;src/level.c:184: for (x = 0; x < 20; x++) {
	ld	hl, #_get_random_apple_position_x_10001_215
	inc	(hl)
	ld	a, (hl)
	sub	a, #0x14
	jr	C, 00121$
;src/level.c:183: for (y = 0; y < 17; y++) {
	ld	hl, #_get_random_apple_position_y_10001_215
	inc	(hl)
	ld	a, (hl)
	sub	a, #0x11
	jr	C, 00123$
00114$:
;src/level.c:194: random_tile = randw() % (empty_tiles.pointer - empty_tiles.data);
	call	_randw
	ld	c, e
	ld	b, d
	ld	hl, #(_get_random_apple_position_empty_tiles_10001_215 + 600)
	ld	a,	(hl+)
	ld	h, (hl)
	sub	a, #<(_get_random_apple_position_empty_tiles_10001_215)
	ld	l, a
	ld	a, h
	sbc	a, #>(_get_random_apple_position_empty_tiles_10001_215)
	ld	h, a
	sra	h
	rr	l
	ld	e, c
	ld	d, b
	ld	c, l
	ld	b, h
	call	__moduint
	ld	hl, #_get_random_apple_position_random_tile_10002_232
	ld	a, c
	ld	(hl+), a
;src/level.c:195: apple_position = (uint16_t)empty_tiles.data[random_tile];
	ld	a, b
	ld	(hl-), a
	ld	a, (hl+)
	ld	c, (hl)
	add	a, a
	rl	c
	ld	l, a
	ld	h, c
	ld	de, #_get_random_apple_position_empty_tiles_10001_215
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	ld	hl, #_apple_position
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
;src/level.c:196: }
	ret
;src/level.c:198: static void update_apple_tile(void) {
;	---------------------------------
; Function update_apple_tile
; ---------------------------------
_update_apple_tile:
;src/level.c:199: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:200: *(uint8_t *)apple_position = APPLE;
	ld	a, (_apple_position)
	ld	l, a
	ld	a, (_apple_position + 1)
	ld	h, a
	ld	(hl), #0x20
;src/level.c:201: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/level.c:202: *(uint8_t *)apple_position = objects_palette_id;
	ld	a, (_apple_position)
	ld	c, a
	ld	hl, #_apple_position + 1
	ld	b, (hl)
	ld	a, (_objects_palette_id)
	ld	(bc), a
;src/level.c:203: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:204: }
	ret
;src/level.c:207: static inline void reset_level(void) {
;	---------------------------------
; Function reset_level
; ---------------------------------
_reset_level:
;src/level.c:208: vsync();
	call	_vsync
;src/level.c:209: DISPLAY_OFF;
	call	_display_off
;src/level.c:212: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:213: vmemset((void*)VRAM_TILEMAP0, 0, 1024);
	ld	de, #0x0400
	push	de
	xor	a, a
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:214: DISPLAY_BKG_TILEDATA_BLOCKS01;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x10
	ldh	(_LCDC_REG + 0), a
;src/level.c:215: DISPLAY_BKG_TILEMAP0;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xf7
	ldh	(_LCDC_REG + 0), a
;src/level.c:216: set_bkg_tiles(0, 0, 20, 18, level_tilemap);
	ld	de, #_level_tilemap
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
;src/level.c:217: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/level.c:218: vmemset((void*)VRAM_ATTRIBUTEMAP0, BKGF_BANK0 | level_palette_id, 1024);
	ld	a, (_level_palette_id)
	ld	de, #0x0400
	push	de
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:221: set_bkg_attribute_xy(6,  17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:222: set_bkg_attribute_xy(7,  17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:223: set_bkg_attribute_xy(8,  17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:224: set_bkg_attribute_xy(16, 17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x10
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:225: set_bkg_attribute_xy(17, 17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a,#0x11
	ld	e,a
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:226: set_bkg_attribute_xy(18, 17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x12
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:229: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:230: ENABLE_RAM;
	ld	hl, #_rRAMG
	ld	(hl), #0x0a
;src/level.c:231: set_bkg_tile_xy(6, 17, ((saved_data.hiscore >> 8) & 0xF) + 128);
	ld	hl, #(_saved_data + 4)
	ld	a, (hl+)
	ld	a, (hl)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;src/level.c:232: set_bkg_tile_xy(7, 17, ((saved_data.hiscore >> 4) & 0xF) + 128);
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
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;src/level.c:233: set_bkg_tile_xy(8, 17, (saved_data.hiscore & 0xF) + 128);
	ld	a, (#(_saved_data + 4) + 0)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;src/level.c:234: DISABLE_RAM;
;src/level.c:237: score = 0;
	xor	a, a
	ld	(#_rRAMG), a
	ld	hl, #_score
	ld	(hl+), a
	ld	(hl), a
;src/level.c:238: update_score_digits();
	call	_update_score_digits
;src/level.c:241: set_tile_to_snake(5, 13, TAIL_RIGHT);
	ld	a, #0x04
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x05
	call	_set_tile_to_snake
;src/level.c:242: set_tile_to_snake(6, 13, BODY_RIGHT);
	ld	a, #0x08
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x06
	call	_set_tile_to_snake
;src/level.c:243: set_tile_to_snake(7, 13, HEAD_RIGHT);
	xor	a, a
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x07
	call	_set_tile_to_snake
;src/level.c:244: snake_list.pointer = snake_list.data;
	ld	hl, #(_snake_list + 600)
	ld	(hl), #<(_snake_list)
	inc	hl
	ld	(hl), #>(_snake_list)
;src/level.c:245: *snake_list.pointer = (uint16_t)get_bkg_xy_addr(7, 13);
	ld	e, #0x0d
	ld	a, #0x07
	call	_get_bkg_xy_addr
	ld	hl, #_snake_list
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:246: snake_list.pointer++;
	ld	hl, #(_snake_list + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	ld	hl, #(_snake_list + 600)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:247: *snake_list.pointer = (uint16_t)get_bkg_xy_addr(6, 13);
	push	bc
	ld	e, #0x0d
	ld	a, #0x06
	call	_get_bkg_xy_addr
	ld	e, c
	ld	d, b
	pop	bc
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/level.c:248: snake_list.pointer++;
	ld	hl, #(_snake_list + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	ld	hl, #(_snake_list + 600)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:249: *snake_list.pointer = (uint16_t)get_bkg_xy_addr(5, 13);
	push	bc
	ld	e, #0x0d
	ld	a, #0x05
	call	_get_bkg_xy_addr
	ld	e, c
	ld	d, b
	pop	bc
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/level.c:251: get_random_apple_position();
	call	_get_random_apple_position
;src/level.c:252: update_apple_tile();
	call	_update_apple_tile
;src/level.c:254: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
;src/level.c:256: }
	ret
;src/level.c:260: inline void level(void) {
;	---------------------------------
; Function level
; ---------------------------------
_level::
;src/level.c:208: vsync();
	call	_vsync
;src/level.c:209: DISPLAY_OFF;
	call	_display_off
;src/level.c:212: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:213: vmemset((void*)VRAM_TILEMAP0, 0, 1024);
	ld	de, #0x0400
	push	de
	xor	a, a
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:214: DISPLAY_BKG_TILEDATA_BLOCKS01;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x10
	ldh	(_LCDC_REG + 0), a
;src/level.c:215: DISPLAY_BKG_TILEMAP0;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xf7
	ldh	(_LCDC_REG + 0), a
;src/level.c:216: set_bkg_tiles(0, 0, 20, 18, level_tilemap);
	ld	de, #_level_tilemap
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
;src/level.c:217: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/level.c:218: vmemset((void*)VRAM_ATTRIBUTEMAP0, BKGF_BANK0 | level_palette_id, 1024);
	ld	a, (_level_palette_id)
	ld	de, #0x0400
	push	de
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:221: set_bkg_attribute_xy(6,  17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:222: set_bkg_attribute_xy(7,  17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:223: set_bkg_attribute_xy(8,  17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:224: set_bkg_attribute_xy(16, 17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x10
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:225: set_bkg_attribute_xy(17, 17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	a,#0x11
	ld	e,a
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:226: set_bkg_attribute_xy(18, 17, BKGF_BANK0 | digit_level_palette_id);
	ld	a, (_digit_level_palette_id)
	ld	b, a
;/home/eric/bin/gbdk/include/gb/gb.h:1423: VBK_REG = VBK_ATTRIBUTES;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;/home/eric/bin/gbdk/include/gb/gb.h:1424: addr = set_bkg_tile_xy(x, y, a);
	push	bc
	inc	sp
	ld	e, #0x11
	ld	a, #0x12
	call	_set_bkg_tile_xy
;/home/eric/bin/gbdk/include/gb/gb.h:1425: VBK_REG = VBK_TILES;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:229: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:230: ENABLE_RAM;
	ld	hl, #_rRAMG
	ld	(hl), #0x0a
;src/level.c:231: set_bkg_tile_xy(6, 17, ((saved_data.hiscore >> 8) & 0xF) + 128);
	ld	hl, #(_saved_data + 4)
	ld	a, (hl+)
	ld	a, (hl)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x06
	call	_set_bkg_tile_xy
;src/level.c:232: set_bkg_tile_xy(7, 17, ((saved_data.hiscore >> 4) & 0xF) + 128);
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
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x07
	call	_set_bkg_tile_xy
;src/level.c:233: set_bkg_tile_xy(8, 17, (saved_data.hiscore & 0xF) + 128);
	ld	a, (#(_saved_data + 4) + 0)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;src/level.c:234: DISABLE_RAM;
;src/level.c:237: score = 0;
	xor	a, a
	ld	(#_rRAMG), a
	ld	hl, #_score
	ld	(hl+), a
	ld	(hl), a
;src/level.c:238: update_score_digits();
	call	_update_score_digits
;src/level.c:241: set_tile_to_snake(5, 13, TAIL_RIGHT);
	ld	a, #0x04
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x05
	call	_set_tile_to_snake
;src/level.c:242: set_tile_to_snake(6, 13, BODY_RIGHT);
	ld	a, #0x08
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x06
	call	_set_tile_to_snake
;src/level.c:243: set_tile_to_snake(7, 13, HEAD_RIGHT);
	xor	a, a
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x07
	call	_set_tile_to_snake
;src/level.c:244: snake_list.pointer = snake_list.data;
	ld	hl, #(_snake_list + 600)
	ld	(hl), #<(_snake_list)
	inc	hl
	ld	(hl), #>(_snake_list)
;src/level.c:245: *snake_list.pointer = (uint16_t)get_bkg_xy_addr(7, 13);
	ld	e, #0x0d
	ld	a, #0x07
	call	_get_bkg_xy_addr
	ld	hl, #_snake_list
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:246: snake_list.pointer++;
	ld	hl, #(_snake_list + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	ld	hl, #(_snake_list + 600)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:247: *snake_list.pointer = (uint16_t)get_bkg_xy_addr(6, 13);
	push	bc
	ld	e, #0x0d
	ld	a, #0x06
	call	_get_bkg_xy_addr
	ld	e, c
	ld	d, b
	pop	bc
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/level.c:248: snake_list.pointer++;
	ld	hl, #(_snake_list + 600)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	ld	hl, #(_snake_list + 600)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:249: *snake_list.pointer = (uint16_t)get_bkg_xy_addr(5, 13);
	push	bc
	ld	e, #0x0d
	ld	a, #0x05
	call	_get_bkg_xy_addr
	ld	e, c
	ld	d, b
	pop	bc
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/level.c:251: get_random_apple_position();
	call	_get_random_apple_position
;src/level.c:252: update_apple_tile();
	call	_update_apple_tile
;src/level.c:254: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
;src/level.c:264: while (true) vsync();
00102$:
	call	_vsync
;src/level.c:265: }
	jr	00102$
	.area _CODE
	.area _INITIALIZER
__xinit____EMU_PROFILER_INIT:
	.dw _EMU_profiler_message
__xinit__direction:
	.db #0x00	; 0
	.area _CABS (ABS)
