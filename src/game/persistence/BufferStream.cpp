// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/BufferStream.cpp and BufferStream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
#include "Stream.h"

// Partial storage view. Field roles follow the reference. Miami context
// confirms the inline-buffer address and position word at offset 0x418.
class BufferStream : public Stream {
    char localBuffer[1024];
    int mode;
    char* data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
public:
    int Tell() const;
};

int __attribute__((weak)) BufferStream::Tell() const
{
    return position;
}
