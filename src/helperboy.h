#pragma once
#include <stdint.h>
#include <rand.h>
#include <stdbool.h>
#include <gb/gb.h>
#include <gb/cgb.h>
#include <gb/hardware.h>
#include <gbdk/incbin.h>
#include <gbdk/emu_debug.h>

// My library for more readable code.
// Includes nessesary modules for anything GBC.

#define VRAM_BLOCK0 0x8000
#define VRAM_BLOCK1 0x8800
#define VRAM_BLOCK2 0x9000
#define VRAM_TILEMAP0 0x9800
#define VRAM_TILEMAP1 0x9C00
#define VRAM_ATTRIBUTEMAP0 0x9800
#define VRAM_ATTRIBUTEMAP1 0x9C00

#define ATTRIBUTE_TILE_BANK1 (1 << 3)
#define ATTRIBUTE_FLIPX (1 << 5)
#define ATTRIBUTE_FLIPY (1 << 6)

#define SWITCH_TO_VRAM0 rVBK = VBK_BANK_0
#define SWITCH_TO_VRAM1 rVBK = VBK_BANK_1
#define DISPLAY_BKG_TILEMAP0 rLCDC &= ~LCDCF_BG9C00
#define DISPLAY_BKG_TILEMAP1 rLCDC |= LCDCF_BG9C00
#define DISPLAY_BKG_TILEDATA_BLOCKS01 rLCDC |= LCDCF_BG8000
#define DISPLAY_BKG_TILEDATA_BLOCKS21 rLCDC &= ~LCDCF_BG8000
#define IS_IN_HBLANK ((rSTAT & 0b11) == 0)
