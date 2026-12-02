// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/Stream.cpp and Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.

// Isolated dispatch view. The destructor pair, Close and Read precede
// Write(const void*, int), matching the observed vtable byte offset 16.
// This declaration does not establish Stream storage or the full vtable.
class Stream {
public:
    virtual ~Stream() = 0;
    virtual void Close() = 0;
    virtual int Read(void*, int) = 0;
    virtual int Write(const void*, int) = 0;
    void Write(char);
};

void Stream::Write(char value)
{
    Write(&value, 1);
}
