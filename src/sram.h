#pragma once

typedef struct {
    uint32_t signature;   // 0x10203040
    uint16_t hiscore;
} SavedData;

extern SavedData saved_data;
