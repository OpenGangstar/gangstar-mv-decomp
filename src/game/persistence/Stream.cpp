// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Stream.cpp. License in ../rendering/WCH-LICENSE.txt.
#include "Stream.h"

void Stream::Close()
{
    isOpen = false;
}
