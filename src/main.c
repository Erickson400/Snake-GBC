#include "helperboy.h"
#include "graphics.h"
#include "sram.h"
#include "level.h"

const uint8_t splash_palette_id_0    = 0;
const uint8_t splash_palette_id_1    = 1;
const uint8_t title_palette_id       = 2;
const uint8_t level_palette_id       = 3;
const uint8_t digits_palette_id      = 4;
const uint8_t digit_level_palette_id = 5;
const uint8_t objects_palette_id     = 6;

static inline void load_tile_data(void) {
    SWITCH_TO_VRAM1;
    set_tile_data(0, INCBIN_SIZE(splash_tiles) / 16, splash_tiles, 128);
    set_tile_data(128, INCBIN_SIZE(title_tiles) / 16, title_tiles, 128);
    set_tile_data(0, INCBIN_SIZE(digits_tiles) / 16, digits_tiles, 0x90);
    SWITCH_TO_VRAM0;
    set_tile_data(0, INCBIN_SIZE(level_tiles) / 16, level_tiles, 128);
    set_tile_data(32, INCBIN_SIZE(objects_tiles) / 16, objects_tiles, 128);
    set_tile_data(128, INCBIN_SIZE(digits_tiles) / 16, digits_tiles, 128);
}

static inline void load_palettes(void) {
    set_bkg_palette(splash_palette_id_0, INCBIN_SIZE(splash_palette) / 8, (palette_color_t *)splash_palette);
    set_bkg_palette(title_palette_id, INCBIN_SIZE(title_palette) / 8, (palette_color_t *)title_palette);
    set_bkg_palette(level_palette_id, INCBIN_SIZE(level_palette) / 8, (palette_color_t *)level_palette);
    set_bkg_palette(digits_palette_id, INCBIN_SIZE(digits_palette) / 8, (palette_color_t *)digits_palette);
    set_bkg_palette(digit_level_palette_id, INCBIN_SIZE(digit_level_palette) / 8, (palette_color_t *)digit_level_palette);
    set_bkg_palette(objects_palette_id, INCBIN_SIZE(objects_palette) / 8, (palette_color_t *)objects_palette);
}

static inline void load_splash_tilemap(void) {
    SWITCH_TO_VRAM0;
    vmemset((void *)VRAM_TILEMAP0, 0xD, 1024);
    vmemcpy((void *)VRAM_TILEMAP0, splash_tilemap, INCBIN_SIZE(splash_tilemap));
    SWITCH_TO_VRAM1;
    vmemset((void *)VRAM_ATTRIBUTEMAP0, BKGF_BANK1, 1024);
    vmemcpy((void *)VRAM_ATTRIBUTEMAP0, splash_attributes, INCBIN_SIZE(splash_attributes));
}

static inline void load_title_tilemap(void) {
    SWITCH_TO_VRAM0;
    vmemset((void *)VRAM_TILEMAP1, 0, 1024);
    DISPLAY_BKG_TILEMAP1;
    set_bkg_tiles(0, 0, 20, 18, title_tilemap);
    DISPLAY_BKG_TILEMAP0;
    SWITCH_TO_VRAM1;
    vmemset((void *)VRAM_ATTRIBUTEMAP1, ATTRIBUTE_TILE_BANK1 | title_palette_id, 1024);
}

static inline void fade_out_splash(void) {
    vsync();
    DISPLAY_BKG_TILEDATA_BLOCKS01;

    // Wait 2 seconds
    for (uint8_t i = 0; i < 120; i++) {
        vsync();
    }

    // Fade to black in 1 second
    const palette_color_t * fade_out_palettes = splash_fade_out_palettes;
    for (uint8_t i = 0; i < 60; i++) {
        vsync();
        set_bkg_palette(0, 2, fade_out_palettes);
        fade_out_palettes += 8;
    }
}

static inline void fade_in_title(void) {
    vsync();
    DISPLAY_BKG_TILEMAP1;
    move_bkg(0, 0);

    // Set palette to black
    static const palette_color_t black_palette[4] = {RGB_BLACK, RGB_BLACK, RGB_BLACK, RGB_BLACK};
    set_bkg_palette(2, 1, black_palette);

    // Fade to colors in 1 second
    const palette_color_t * fade_in_palettes = title_fade_in_palettes;
    for (uint8_t i = 0; i < 60; i++) {
        vsync();
        set_bkg_palette(2, 1, fade_in_palettes);
        fade_in_palettes += 4;
    }
}

static inline void title(void) {
    // Validate Hiscore
    ENABLE_RAM;
    if (saved_data.signature != 0x10203040) {
        saved_data.signature = 0x10203040;
        saved_data.hiscore = 0;
    }
    vsync();
    SWITCH_TO_VRAM0;
    DISPLAY_BKG_TILEDATA_BLOCKS21;  // Switch tile segment from splash-title to title-digits
    set_bkg_tile_xy(6, 17, (saved_data.hiscore >> 8) & 0xF);
    set_bkg_attribute_xy(6, 17, digits_palette_id | BKGF_BANK1);
    set_bkg_tile_xy(7, 17, (saved_data.hiscore >> 4) & 0xF);
    set_bkg_attribute_xy(7, 17, digits_palette_id | BKGF_BANK1);
    set_bkg_tile_xy(8, 17, saved_data.hiscore & 0xF);
    set_bkg_attribute_xy(8, 17, digits_palette_id | BKGF_BANK1);
    DISABLE_RAM;
    // Wait 1 second
    for (uint8_t i = 0; i < 60; i++) {
        vsync();
    }

    // Start blinking animation
    static bool is_start_visible = true;
    const palette_color_t * const original_color = (palette_color_t *)title_palette + 3;
    while (true) {
        // Wait 0.5 seconds, and check for input while waiting.
        for (uint8_t i = 0; i < 30; i++) {
            // Check if start is pressed,
            if (joypad() & J_START) {
                return;
            }
            vsync();
        }

        if (is_start_visible) {
            set_bkg_palette_entry(title_palette_id, 3, RGB_WHITE);
        } else {
            set_bkg_palette_entry(title_palette_id, 3, *original_color);
        }
        is_start_visible = !is_start_visible;

        // Increment RNG variable
        rand();
    }
}

void main(void)
{
    initrand(12345);

    // Load graphics
    vsync();
    DISPLAY_OFF;
    load_tile_data();
    load_palettes();
    load_splash_tilemap();
    load_title_tilemap();
    move_bkg((uint8_t)-25, (uint8_t)-55);
    DISPLAY_ON;

    fade_out_splash();
    while (true) {
        fade_in_title();
        title();
        level();
    }
}

