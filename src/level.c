#include "level.h"

typedef enum {
    RIGHT,
    DOWN,
    LEFT,
    UP,
} Direction;

typedef enum {
    EMPTY = 2,
    APPLE = 32,
    HEAD_H,
    HEAD_V,
    TAIL_H,
    TAIL_V,
    BODY_H,
    BODY_V,
    CORNER,
} TileIndex;

typedef enum {
    HEAD_RIGHT,
    HEAD_DOWN,
    HEAD_LEFT,
    HEAD_UP,
    TAIL_RIGHT,
    TAIL_DOWN,
    TAIL_LEFT,
    TAIL_UP,
    BODY_RIGHT,
    BODY_DOWN,
    BODY_LEFT,
    BODY_UP,
    CORNER_LU,
    CORNER_UR,
    CORNER_RD,
    CORNER_DL,
} SnakeTileType;

typedef struct {
    Direction snake_direction;
    uint8_t * body[300];     // Tiles the snake occupies.The head is index 0, and tail is length - 1.
    uint16_t length;
    uint16_t score;
} Snake;

extern const uint8_t level_palette_id;
extern const uint8_t digit_level_palette_id;
extern const uint8_t objects_palette_id;

static Snake snake;
static uint16_t apple_address;

static void update_score_digits(void);
static void set_tile_to_empty(uint8_t x, uint8_t y);
static void set_tile_to_apple(uint8_t x, uint8_t y);
static void set_tile_to_snake(uint8_t x, uint8_t y, const SnakeTileType snake_tile);
static inline void reset_level(void);
static void update_apple(void);

static void update_score_digits(void) {
    SWITCH_TO_VRAM0;
    set_bkg_tile_xy(16, 17, ((snake.score >> 8) & 0xF) + 128);
    set_bkg_tile_xy(17, 17, ((snake.score >> 4) & 0xF) + 128);
    set_bkg_tile_xy(18, 17, (snake.score & 0xF) + 128);
}

static void set_tile_to_empty(uint8_t x, uint8_t y) {
    SWITCH_TO_VRAM0;
    set_bkg_tile_xy(x, y, EMPTY);
    set_bkg_attribute_xy(x, y, level_palette_id);
}

static void set_tile_to_apple(uint8_t x, uint8_t y) {
    SWITCH_TO_VRAM0;
    set_bkg_tile_xy(x, y, APPLE);
    set_bkg_attribute_xy(x, y, objects_palette_id);
}

static void set_tile_to_snake(uint8_t x, uint8_t y, const SnakeTileType snake_tile) {
    SWITCH_TO_VRAM0;
    switch (snake_tile) {
        case HEAD_RIGHT:
            set_bkg_tile_xy(x, y, HEAD_H);
            set_bkg_attribute_xy(x, y, objects_palette_id);
            break;
        case HEAD_DOWN:
            set_bkg_tile_xy(x, y, HEAD_V);
            set_bkg_attribute_xy(x, y, objects_palette_id);
            break;
        case HEAD_LEFT:
            set_bkg_tile_xy(x, y, HEAD_H);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
            break;
        case HEAD_UP:
            set_bkg_tile_xy(x, y, HEAD_V);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
            break;

        case TAIL_RIGHT:
            set_bkg_tile_xy(x, y, TAIL_H);
            set_bkg_attribute_xy(x, y, objects_palette_id);
            break;
        case TAIL_DOWN:
            set_bkg_tile_xy(x, y, TAIL_V);
            set_bkg_attribute_xy(x, y, objects_palette_id);
            break;
        case TAIL_LEFT:
            set_bkg_tile_xy(x, y, TAIL_H);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
            break;
        case TAIL_UP:
            set_bkg_tile_xy(x, y, TAIL_V);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
            break;

        case BODY_RIGHT:
            set_bkg_tile_xy(x, y, BODY_H);
            set_bkg_attribute_xy(x, y, objects_palette_id);
            break;
        case BODY_DOWN:
            set_bkg_tile_xy(x, y, BODY_V);
            set_bkg_attribute_xy(x, y, objects_palette_id);
            break;
        case BODY_LEFT:
            set_bkg_tile_xy(x, y, BODY_H);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
            break;
        case BODY_UP:
            set_bkg_tile_xy(x, y, BODY_V);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
            break;

        case CORNER_LU:
            set_bkg_tile_xy(x, y, CORNER);
            set_bkg_attribute_xy(x, y, objects_palette_id);
            break;
        case CORNER_UR:
            set_bkg_tile_xy(x, y, CORNER);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | objects_palette_id);
            break;
        case CORNER_RD:
            set_bkg_tile_xy(x, y, CORNER);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPX | ATTRIBUTE_FLIPY | objects_palette_id);
            break;
        case CORNER_DL:
            set_bkg_tile_xy(x, y, CORNER);
            set_bkg_attribute_xy(x, y, ATTRIBUTE_FLIPY | objects_palette_id);
            break;
        default:
            break;
    }
}
/*
static void get_random_apple_position(void) {
    SWITCH_TO_VRAM0;
    DISPLAY_BKG_TILEMAP0;

    static uint8_t y = 0;
    static uint8_t x = 0;
    static uint8_t * tile_ptr;
    static uint8_t tile;
    static List empty_tiles;
    empty_tiles.pointer = empty_tiles.data;

    // Loop through the tilemap and append empty tiles to the empty_tiles list.
    if (rLCDC & LCDCF_ON) {
        // NOTE: If running while the LCD is on, try to run it as close as possible to scanline 0.
        // Do not run while on VBlank.
        for (; y < 20; y++) {
            for (; x < 17; x++) {
                tile_ptr = get_bkg_xy_addr(x, y);
                while(!IS_IN_HBLANK) {}
                tile = *tile_ptr;

                if (tile == EMPTY) {
                    *empty_tiles.pointer = (uint16_t)tile_ptr;
                    empty_tiles.pointer++;
                }
            }
        }
    }
    static uint16_t random_tile = 0;
    random_tile = randw() % (empty_tiles.pointer - empty_tiles.data);
    apple_position = (uint16_t)empty_tiles.data[random_tile];
}
*/

static void update_apple(void) {
    SWITCH_TO_VRAM0;
    *(uint8_t *)apple_address = APPLE;
    SWITCH_TO_VRAM1;
    *(uint8_t *)apple_address = objects_palette_id;
    SWITCH_TO_VRAM0;
}

static inline void reset_level(void) {
    vsync();
    DISPLAY_OFF;
    
    // Load tilemap
    SWITCH_TO_VRAM0;
    vmemset((void*)VRAM_TILEMAP0, 0, 1024);
    DISPLAY_BKG_TILEDATA_BLOCKS01;
    DISPLAY_BKG_TILEMAP0;
    set_bkg_tiles(0, 0, 20, 18, level_tilemap);
    SWITCH_TO_VRAM1;
    vmemset((void*)VRAM_ATTRIBUTEMAP0, BKGF_BANK0 | level_palette_id, 1024);
    
    // Set attributes for digits
    set_bkg_attribute_xy(6,  17, BKGF_BANK0 | digit_level_palette_id);
    set_bkg_attribute_xy(7,  17, BKGF_BANK0 | digit_level_palette_id);
    set_bkg_attribute_xy(8,  17, BKGF_BANK0 | digit_level_palette_id);
    set_bkg_attribute_xy(16, 17, BKGF_BANK0 | digit_level_palette_id);
    set_bkg_attribute_xy(17, 17, BKGF_BANK0 | digit_level_palette_id);
    set_bkg_attribute_xy(18, 17, BKGF_BANK0 | digit_level_palette_id);

    // Render hiscore
    SWITCH_TO_VRAM0;
    ENABLE_RAM;
    set_bkg_tile_xy(6, 17, ((saved_data.hiscore >> 8) & 0xF) + 128);
    set_bkg_tile_xy(7, 17, ((saved_data.hiscore >> 4) & 0xF) + 128);
    set_bkg_tile_xy(8, 17, (saved_data.hiscore & 0xF) + 128);
    DISABLE_RAM;

    // Render score
    snake.score = 0;
    update_score_digits();

    // Place snake tiles.
    set_tile_to_snake(5, 13, TAIL_RIGHT);
    set_tile_to_snake(6, 13, BODY_RIGHT);
    set_tile_to_snake(7, 13, HEAD_RIGHT);
    snake.length = 0;
    *snake.body[snake.length] = (uint16_t)get_bkg_xy_addr(7, 13);
    snake.length++;
    *snake.body[snake.length]  = (uint16_t)get_bkg_xy_addr(6, 13);
    snake.length++;
    *snake.body[snake.length]  = (uint16_t)get_bkg_xy_addr(5, 13);

    // Spawn apple
    uint8_t y = 0;
    uint8_t x = 0;
    uint8_t * empty_tiles[300];
    uint8_t * empty_tiles_ptr = empty_tiles;
    uint8_t * tile_ptr;
    for (y = 0; y < 17; y++) {
        for (x = 0; x < 20; x++) {
            tile_ptr = get_bkg_xy_addr(x, y);
            if (*tile_ptr == EMPTY) {
                *empty_tiles_ptr = tile_ptr;
                empty_tiles_ptr++;
            }
        }
    }
    uint16_t random_tile = (uint16_t)empty_tiles[randw() % (empty_tiles_ptr - empty_tiles)];
    apple_address = random_tile;
    update_apple();
    
    DISPLAY_ON;
}



inline void level(void) {
    reset_level();


    while (true) vsync();
}