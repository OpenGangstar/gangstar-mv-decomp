// Storage declarations adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, persistence/Stream.h.
// License retained in ../rendering/WCH-LICENSE.txt.
#ifndef MV_PERSISTENCE_STREAM_H
#define MV_PERSISTENCE_STREAM_H

// Isolated storage view. Virtual method slots are not reconstructed.
class Stream {
    const void* vtable;
protected:
    bool isOpen;
public:
    void Close();
};

#endif
