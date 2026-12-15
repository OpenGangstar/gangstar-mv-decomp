// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp:128. See src/game/world/WCH-LICENSE.txt.

extern "C" unsigned int strlen(const char*);

void strRev(char* text)
{
    char* end = text + strlen(text) - 1;
    char* start = text;
    while (start < end) {
        const char value = *start;
        *start++ = *end;
        *end-- = value;
    }
}
