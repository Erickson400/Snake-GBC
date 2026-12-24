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
_snake:
	.ds 605
_apple_address:
	.ds 2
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
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;src/level.c:62: static void update_score_digits(void) {
;	---------------------------------
; Function update_score_digits
; ---------------------------------
_update_score_digits:
;src/level.c:63: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:64: set_bkg_tile_xy(16, 17, ((snake.score >> 8) & 0xF) + 128);
	ld	hl, #(_snake + 603)
	ld	a, (hl+)
	ld	a, (hl)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x10
	call	_set_bkg_tile_xy
;src/level.c:65: set_bkg_tile_xy(17, 17, ((snake.score >> 4) & 0xF) + 128);
	ld	hl, #(_snake + 603)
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
;src/level.c:66: set_bkg_tile_xy(18, 17, (snake.score & 0xF) + 128);
	ld	a, (#(_snake + 603) + 0)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x12
	call	_set_bkg_tile_xy
;src/level.c:67: }
	ret
;src/level.c:69: static void set_tile_to_empty(uint8_t x, uint8_t y) {
;	---------------------------------
; Function set_tile_to_empty
; ---------------------------------
_set_tile_to_empty:
	ld	d, a
;src/level.c:70: SWITCH_TO_VRAM0;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:71: set_bkg_tile_xy(x, y, EMPTY);
	push	de
	ld	a, #0x02
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:72: set_bkg_attribute_xy(x, y, level_palette_id);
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
;src/level.c:72: set_bkg_attribute_xy(x, y, level_palette_id);
;src/level.c:73: }
	ret
;src/level.c:75: static void set_tile_to_apple(uint8_t x, uint8_t y) {
;	---------------------------------
; Function set_tile_to_apple
; ---------------------------------
_set_tile_to_apple:
	ld	d, a
;src/level.c:76: SWITCH_TO_VRAM0;
	ld	a, #0x00
	ldh	(_VBK_REG + 0), a
;src/level.c:77: set_bkg_tile_xy(x, y, APPLE);
	push	de
	ld	a, #0x20
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:78: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:78: set_bkg_attribute_xy(x, y, objects_palette_id);
;src/level.c:79: }
	ret
;src/level.c:81: static void set_tile_to_snake(uint8_t x, uint8_t y, const SnakeTileType snake_tile) {
;	---------------------------------
; Function set_tile_to_snake
; ---------------------------------
_set_tile_to_snake:
	ld	d, a
;src/level.c:82: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:83: switch (snake_tile) {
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
;src/level.c:84: case HEAD_RIGHT:
00101$:
;src/level.c:85: set_bkg_tile_xy(x, y, HEAD_H);
	push	de
	ld	a, #0x21
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:86: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:87: break;
	jp	00135$
;src/level.c:88: case HEAD_DOWN:
00102$:
;src/level.c:89: set_bkg_tile_xy(x, y, HEAD_V);
	push	de
	ld	a, #0x22
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:90: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:91: break;
	jp	00135$
;src/level.c:92: case HEAD_LEFT:
00103$:
;src/level.c:93: set_bkg_tile_xy(x, y, HEAD_H);
	push	de
	ld	a, #0x21
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:94: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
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
;src/level.c:95: break;
	jp	00135$
;src/level.c:96: case HEAD_UP:
00104$:
;src/level.c:97: set_bkg_tile_xy(x, y, HEAD_V);
	push	de
	ld	a, #0x22
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:98: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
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
;src/level.c:99: break;
	jp	00135$
;src/level.c:101: case TAIL_RIGHT:
00105$:
;src/level.c:102: set_bkg_tile_xy(x, y, TAIL_H);
	push	de
	ld	a, #0x23
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:103: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:104: break;
	jp	00135$
;src/level.c:105: case TAIL_DOWN:
00106$:
;src/level.c:106: set_bkg_tile_xy(x, y, TAIL_V);
	push	de
	ld	a, #0x24
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:107: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:108: break;
	jp	00135$
;src/level.c:109: case TAIL_LEFT:
00107$:
;src/level.c:110: set_bkg_tile_xy(x, y, TAIL_H);
	push	de
	ld	a, #0x23
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:111: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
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
;src/level.c:112: break;
	jp	00135$
;src/level.c:113: case TAIL_UP:
00108$:
;src/level.c:114: set_bkg_tile_xy(x, y, TAIL_V);
	push	de
	ld	a, #0x24
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:115: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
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
;src/level.c:116: break;
	jp	00135$
;src/level.c:118: case BODY_RIGHT:
00109$:
;src/level.c:119: set_bkg_tile_xy(x, y, BODY_H);
	push	de
	ld	a, #0x25
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:120: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:121: break;
	jp	00135$
;src/level.c:122: case BODY_DOWN:
00110$:
;src/level.c:123: set_bkg_tile_xy(x, y, BODY_V);
	push	de
	ld	a, #0x26
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:124: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:125: break;
	jp	00135$
;src/level.c:126: case BODY_LEFT:
00111$:
;src/level.c:127: set_bkg_tile_xy(x, y, BODY_H);
	push	de
	ld	a, #0x25
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:128: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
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
;src/level.c:129: break;
	jp	00135$
;src/level.c:130: case BODY_UP:
00112$:
;src/level.c:131: set_bkg_tile_xy(x, y, BODY_V);
	push	de
	ld	a, #0x26
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:132: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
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
;src/level.c:133: break;
	jr	00135$
;src/level.c:135: case CORNER_LU:
00113$:
;src/level.c:136: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:137: set_bkg_attribute_xy(x, y, objects_palette_id);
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
;src/level.c:138: break;
	jr	00135$
;src/level.c:139: case CORNER_UR:
00114$:
;src/level.c:140: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:141: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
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
;src/level.c:142: break;
	jr	00135$
;src/level.c:143: case CORNER_RD:
00115$:
;src/level.c:144: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:145: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | ATTRIBUTE_FLIPY | objects_palette_id);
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
;src/level.c:146: break;
	jr	00135$
;src/level.c:147: case CORNER_DL:
00116$:
;src/level.c:148: set_bkg_tile_xy(x, y, CORNER);
	push	de
	ld	a, #0x27
	push	af
	inc	sp
	ld	a, d
	call	_set_bkg_tile_xy
	pop	de
;src/level.c:149: set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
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
;src/level.c:153: }
00135$:
;src/level.c:154: }
	pop	hl
	inc	sp
	jp	(hl)
;src/level.c:190: static void update_apple(void) {
;	---------------------------------
; Function update_apple
; ---------------------------------
_update_apple:
;src/level.c:191: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:192: *(uint8_t *)apple_address = APPLE;
	ld	a, (_apple_address)
	ld	l, a
	ld	a, (_apple_address + 1)
	ld	h, a
	ld	(hl), #0x20
;src/level.c:193: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/level.c:194: *(uint8_t *)apple_address = objects_palette_id;
	ld	a, (_apple_address)
	ld	c, a
	ld	hl, #_apple_address + 1
	ld	b, (hl)
	ld	a, (_objects_palette_id)
	ld	(bc), a
;src/level.c:195: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:196: }
	ret
;src/level.c:198: static inline void reset_level(void) {
;	---------------------------------
; Function reset_level
; ---------------------------------
_reset_level:
	ld	hl, #-605
	add	hl, sp
	ld	sp, hl
;src/level.c:199: vsync();
	call	_vsync
;src/level.c:200: DISPLAY_OFF;
	call	_display_off
;src/level.c:203: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:204: vmemset((void*)VRAM_TILEMAP0, 0, 1024);
	ld	de, #0x0400
	push	de
	xor	a, a
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:205: DISPLAY_BKG_TILEDATA_BLOCKS01;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x10
	ldh	(_LCDC_REG + 0), a
;src/level.c:206: DISPLAY_BKG_TILEMAP0;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xf7
	ldh	(_LCDC_REG + 0), a
;src/level.c:207: set_bkg_tiles(0, 0, 20, 18, level_tilemap);
	ld	de, #_level_tilemap
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
;src/level.c:208: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/level.c:209: vmemset((void*)VRAM_ATTRIBUTEMAP0, BKGF_BANK0 | level_palette_id, 1024);
	ld	a, (_level_palette_id)
	ld	de, #0x0400
	push	de
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:212: set_bkg_attribute_xy(6,  17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:213: set_bkg_attribute_xy(7,  17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:214: set_bkg_attribute_xy(8,  17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:215: set_bkg_attribute_xy(16, 17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:216: set_bkg_attribute_xy(17, 17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:217: set_bkg_attribute_xy(18, 17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:220: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:221: ENABLE_RAM;
	ld	hl, #_rRAMG
	ld	(hl), #0x0a
;src/level.c:222: set_bkg_tile_xy(6, 17, ((saved_data.hiscore >> 8) & 0xF) + 128);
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
;src/level.c:223: set_bkg_tile_xy(7, 17, ((saved_data.hiscore >> 4) & 0xF) + 128);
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
;src/level.c:224: set_bkg_tile_xy(8, 17, (saved_data.hiscore & 0xF) + 128);
	ld	a, (#(_saved_data + 4) + 0)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;src/level.c:225: DISABLE_RAM;
	xor	a, a
	ld	(#_rRAMG),a
;src/level.c:228: snake.score = 0;
	ld	hl, #(_snake + 603)
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/level.c:229: update_score_digits();
	call	_update_score_digits
;src/level.c:232: set_tile_to_snake(5, 13, TAIL_RIGHT);
	ld	a, #0x04
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x05
	call	_set_tile_to_snake
;src/level.c:233: set_tile_to_snake(6, 13, BODY_RIGHT);
	ld	a, #0x08
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x06
	call	_set_tile_to_snake
;src/level.c:234: set_tile_to_snake(7, 13, HEAD_RIGHT);
	xor	a, a
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x07
	call	_set_tile_to_snake
;src/level.c:235: snake.length = 0;
	ld	hl, #(_snake + 601)
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/level.c:236: *snake.body[snake.length] = (uint16_t)get_bkg_xy_addr(7, 13);
	ld	hl, #(_snake + 1)
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	push	hl
	ld	e, #0x0d
	ld	a, #0x07
	call	_get_bkg_xy_addr
	pop	hl
	ld	(hl), c
;src/level.c:237: snake.length++;
	ld	hl, #(_snake + 601)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	ld	hl, #(_snake + 601)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:238: *snake.body[snake.length]  = (uint16_t)get_bkg_xy_addr(6, 13);
	ld	l, c
	ld	h, b
	add	hl, hl
	ld	de, #(_snake + 1)
	add	hl, de
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	push	hl
	ld	e, #0x0d
	ld	a, #0x06
	call	_get_bkg_xy_addr
	pop	hl
	ld	(hl), c
;src/level.c:239: snake.length++;
	ld	hl, #(_snake + 601)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	ld	hl, #(_snake + 601)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:240: *snake.body[snake.length]  = (uint16_t)get_bkg_xy_addr(5, 13);
	ld	l, c
	ld	h, b
	add	hl, hl
	ld	de, #(_snake + 1)
	add	hl, de
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	push	hl
	ld	e, #0x0d
	ld	a, #0x05
	call	_get_bkg_xy_addr
	pop	hl
	ld	(hl), c
;src/level.c:246: uint8_t * empty_tiles_ptr = empty_tiles;
	ld	hl, #0
	add	hl, sp
	ld	c, l
	ld	b, h
;src/level.c:248: for (y = 0; y < 17; y++) {
	ld	hl, #602
	add	hl, sp
	ld	(hl), #0x00
;src/level.c:249: for (x = 0; x < 20; x++) {
00118$:
	ld	hl, #603
	add	hl, sp
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
	ld	b, #0x00
00111$:
;src/level.c:250: tile_ptr = get_bkg_xy_addr(x, y);
	push	bc
	ld	hl, #604
	add	hl, sp
	ld	e, (hl)
	ld	a, b
	call	_get_bkg_xy_addr
	ld	hl, #602
	add	hl, sp
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
	pop	bc
;src/level.c:251: if (*tile_ptr == EMPTY) {
	ld	hl,#0x258
	add	hl,sp
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	sub	a, #0x02
	jr	NZ, 00112$
;src/level.c:252: *empty_tiles_ptr = tile_ptr;
	inc	hl
	inc	hl
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #600
	add	hl, sp
	ld	a, (hl+)
	ld	(de), a
	inc	de
;src/level.c:253: empty_tiles_ptr++;
	ld	a, (hl+)
	inc	hl
	ld	(de), a
	inc	(hl)
	jr	NZ, 00156$
	inc	hl
	inc	(hl)
00156$:
00112$:
;src/level.c:249: for (x = 0; x < 20; x++) {
	inc	b
	ld	a, b
	sub	a, #0x14
	jr	C, 00111$
;src/level.c:248: for (y = 0; y < 17; y++) {
	ld	hl, #603
	add	hl, sp
	ld	a, (hl+)
	ld	c, a
	ld	a, (hl-)
	dec	hl
	ld	b, a
	inc	(hl)
	ld	a, (hl)
	sub	a, #0x11
	jr	C, 00118$
;src/level.c:257: uint16_t random_tile = (uint16_t)empty_tiles[randw() % (empty_tiles_ptr - empty_tiles)];
	call	_randw
	ld	hl, #601
	add	hl, sp
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
	ld	hl,#0x25b
	add	hl,sp
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0
	add	hl, sp
	ld	a, e
	sub	a, l
	ld	e, a
	ld	a, d
	sbc	a, h
	ld	b, a
	ld	c, e
	ld	hl, #601
	add	hl, sp
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	call	__moduint
	sla	c
	rl	b
	ld	hl, #0
	add	hl, sp
	add	hl, bc
	ld	a, (hl+)
	ld	c, (hl)
	ld	hl, #_apple_address
	ld	(hl+), a
	ld	(hl), c
;src/level.c:259: update_apple();
	call	_update_apple
;src/level.c:261: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
;src/level.c:262: }
	ld	hl, #605
	add	hl, sp
	ld	sp, hl
	ret
;src/level.c:266: inline void level(void) {
;	---------------------------------
; Function level
; ---------------------------------
_level::
	ld	hl, #-605
	add	hl, sp
	ld	sp, hl
;src/level.c:199: vsync();
	call	_vsync
;src/level.c:200: DISPLAY_OFF;
	call	_display_off
;src/level.c:203: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:204: vmemset((void*)VRAM_TILEMAP0, 0, 1024);
	ld	de, #0x0400
	push	de
	xor	a, a
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:205: DISPLAY_BKG_TILEDATA_BLOCKS01;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x10
	ldh	(_LCDC_REG + 0), a
;src/level.c:206: DISPLAY_BKG_TILEMAP0;
	ldh	a, (_LCDC_REG + 0)
	and	a, #0xf7
	ldh	(_LCDC_REG + 0), a
;src/level.c:207: set_bkg_tiles(0, 0, 20, 18, level_tilemap);
	ld	de, #_level_tilemap
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
;src/level.c:208: SWITCH_TO_VRAM1;
	ld	a, #0x01
	ldh	(_VBK_REG + 0), a
;src/level.c:209: vmemset((void*)VRAM_ATTRIBUTEMAP0, BKGF_BANK0 | level_palette_id, 1024);
	ld	a, (_level_palette_id)
	ld	de, #0x0400
	push	de
	push	af
	inc	sp
	ld	de, #0x9800
	push	de
	call	_vmemset
	add	sp, #5
;src/level.c:212: set_bkg_attribute_xy(6,  17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:213: set_bkg_attribute_xy(7,  17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:214: set_bkg_attribute_xy(8,  17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:215: set_bkg_attribute_xy(16, 17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:216: set_bkg_attribute_xy(17, 17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:217: set_bkg_attribute_xy(18, 17, BKGF_BANK0 | digit_level_palette_id);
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
;src/level.c:220: SWITCH_TO_VRAM0;
	xor	a, a
	ldh	(_VBK_REG + 0), a
;src/level.c:221: ENABLE_RAM;
	ld	hl, #_rRAMG
	ld	(hl), #0x0a
;src/level.c:222: set_bkg_tile_xy(6, 17, ((saved_data.hiscore >> 8) & 0xF) + 128);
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
;src/level.c:223: set_bkg_tile_xy(7, 17, ((saved_data.hiscore >> 4) & 0xF) + 128);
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
;src/level.c:224: set_bkg_tile_xy(8, 17, (saved_data.hiscore & 0xF) + 128);
	ld	a, (#(_saved_data + 4) + 0)
	and	a, #0x0f
	add	a, #0x80
	push	af
	inc	sp
	ld	e, #0x11
	ld	a, #0x08
	call	_set_bkg_tile_xy
;src/level.c:225: DISABLE_RAM;
	xor	a, a
	ld	(#_rRAMG),a
;src/level.c:228: snake.score = 0;
	ld	hl, #(_snake + 603)
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/level.c:229: update_score_digits();
	call	_update_score_digits
;src/level.c:232: set_tile_to_snake(5, 13, TAIL_RIGHT);
	ld	a, #0x04
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x05
	call	_set_tile_to_snake
;src/level.c:233: set_tile_to_snake(6, 13, BODY_RIGHT);
	ld	a, #0x08
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x06
	call	_set_tile_to_snake
;src/level.c:234: set_tile_to_snake(7, 13, HEAD_RIGHT);
	xor	a, a
	push	af
	inc	sp
	ld	e, #0x0d
	ld	a, #0x07
	call	_set_tile_to_snake
;src/level.c:235: snake.length = 0;
	ld	hl, #(_snake + 601)
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/level.c:236: *snake.body[snake.length] = (uint16_t)get_bkg_xy_addr(7, 13);
	ld	hl, #(_snake + 1)
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	push	hl
	ld	e, #0x0d
	ld	a, #0x07
	call	_get_bkg_xy_addr
	pop	hl
	ld	(hl), c
;src/level.c:237: snake.length++;
	ld	hl, #(_snake + 601)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	ld	hl, #(_snake + 601)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:238: *snake.body[snake.length]  = (uint16_t)get_bkg_xy_addr(6, 13);
	ld	l, c
	ld	h, b
	add	hl, hl
	ld	de, #(_snake + 1)
	add	hl, de
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	push	hl
	ld	e, #0x0d
	ld	a, #0x06
	call	_get_bkg_xy_addr
	pop	hl
	ld	(hl), c
;src/level.c:239: snake.length++;
	ld	hl, #(_snake + 601)
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	ld	hl, #(_snake + 601)
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/level.c:240: *snake.body[snake.length]  = (uint16_t)get_bkg_xy_addr(5, 13);
	ld	l, c
	ld	h, b
	add	hl, hl
	ld	de, #(_snake + 1)
	add	hl, de
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	push	hl
	ld	e, #0x0d
	ld	a, #0x05
	call	_get_bkg_xy_addr
	pop	hl
	ld	(hl), c
;src/level.c:246: uint8_t * empty_tiles_ptr = empty_tiles;
	ld	hl, #0
	add	hl, sp
	ld	c, l
	ld	b, h
;src/level.c:248: for (y = 0; y < 17; y++) {
	ld	hl, #602
	add	hl, sp
	ld	(hl), #0x00
;src/level.c:249: for (x = 0; x < 20; x++) {
00122$:
	ld	hl, #603
	add	hl, sp
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
	ld	b, #0x00
00115$:
;src/level.c:250: tile_ptr = get_bkg_xy_addr(x, y);
	push	bc
	ld	hl, #604
	add	hl, sp
	ld	e, (hl)
	ld	a, b
	call	_get_bkg_xy_addr
	ld	hl, #602
	add	hl, sp
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
	pop	bc
;src/level.c:251: if (*tile_ptr == EMPTY) {
	ld	hl,#0x258
	add	hl,sp
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	sub	a, #0x02
	jr	NZ, 00116$
;src/level.c:252: *empty_tiles_ptr = tile_ptr;
	inc	hl
	inc	hl
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #600
	add	hl, sp
	ld	a, (hl+)
	ld	(de), a
	inc	de
;src/level.c:253: empty_tiles_ptr++;
	ld	a, (hl+)
	inc	hl
	ld	(de), a
	inc	(hl)
	jr	NZ, 00167$
	inc	hl
	inc	(hl)
00167$:
00116$:
;src/level.c:249: for (x = 0; x < 20; x++) {
	inc	b
	ld	a, b
	sub	a, #0x14
	jr	C, 00115$
;src/level.c:248: for (y = 0; y < 17; y++) {
	ld	hl, #603
	add	hl, sp
	ld	a, (hl+)
	ld	c, a
	ld	a, (hl-)
	dec	hl
	ld	b, a
	inc	(hl)
	ld	a, (hl)
	sub	a, #0x11
	jr	C, 00122$
;src/level.c:257: uint16_t random_tile = (uint16_t)empty_tiles[randw() % (empty_tiles_ptr - empty_tiles)];
	call	_randw
	ld	hl, #601
	add	hl, sp
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
	ld	hl,#0x25b
	add	hl,sp
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0
	add	hl, sp
	ld	a, e
	sub	a, l
	ld	e, a
	ld	a, d
	sbc	a, h
	ld	b, a
	ld	c, e
	ld	hl, #601
	add	hl, sp
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	call	__moduint
	sla	c
	rl	b
	ld	hl, #0
	add	hl, sp
	add	hl, bc
	ld	a, (hl+)
	ld	c, (hl)
	ld	hl, #_apple_address
	ld	(hl+), a
	ld	(hl), c
;src/level.c:259: update_apple();
	call	_update_apple
;src/level.c:261: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
;src/level.c:270: while (true) vsync();
00102$:
	call	_vsync
	jr	00102$
;src/level.c:271: }
	ld	hl, #605
	add	hl, sp
	ld	sp, hl
	ret
	.area _CODE
	.area _INITIALIZER
__xinit____EMU_PROFILER_INIT:
	.dw _EMU_profiler_message
	.area _CABS (ABS)
