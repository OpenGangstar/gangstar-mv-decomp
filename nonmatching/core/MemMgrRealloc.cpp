// Reconstructed from Miami retail assembly.
// MemMgr serves requests from its dlmalloc mspaces in order and falls back
// to the system heap, tracking request, live-byte and fallback statistics.
// The fallback branch of Realloc stores the clamped value into the live
// fallback counter (+0xd4), as retail does.

extern "C" {
typedef void* mspace;
void* mspace_malloc(mspace space, unsigned int size);
void* mspace_realloc(mspace space, void* pointer, unsigned int size);
void* malloc(unsigned int size);
void* realloc(void* pointer, unsigned int size);
unsigned int malloc_usable_size(void* pointer);
}

template <class T> inline T max_(T a, T b)
{
    return a < b ? b : a;
}

static inline unsigned int UsableSize(void* pointer)
{
    if (!pointer)
        return 0;
    return malloc_usable_size(pointer);
}

struct MemArena {
    void* memory;
    unsigned int size;
    mspace space;
};

class MemMgr {
public:
    void* Alloc(unsigned int size, const char* file, int line);
    void* Realloc(void* pointer, unsigned int size, const char* file, int line);

    void* vtable;
    MemArena arenas[16];            // +0x04
    unsigned int arenaCount;        // +0xc4
    unsigned int allocationCount;   // +0xc8
    unsigned int usedBytes;         // +0xcc
    unsigned int peakUsedBytes;     // +0xd0
    unsigned int systemBytes;       // +0xd4
    unsigned int peakSystemBytes;   // +0xd8
    unsigned int largestRequest;    // +0xdc
};

typedef char MemMgrLayout[sizeof(MemMgr) == 0xe0 ? 1 : -1];

void* MemMgr::Alloc(unsigned int size, const char*, int)
{
    largestRequest = max_(size, largestRequest);
    ++allocationCount;
    usedBytes += size;
    peakUsedBytes = max_(usedBytes, peakUsedBytes);
    for (unsigned int i = 0; i < arenaCount; ++i) {
        void* memory = mspace_malloc(arenas[i].space, size);
        if (memory)
            return memory;
    }
    systemBytes += size;
    if (systemBytes > peakSystemBytes)
        peakSystemBytes = systemBytes;
    return malloc(size);
}

void* MemMgr::Realloc(void* pointer, unsigned int size, const char*, int)
{
    largestRequest = max_(size, largestRequest);
    unsigned int oldSize;
    if (!pointer)
        oldSize = 0;
    else
        oldSize = malloc_usable_size(pointer);
    usedBytes += size - oldSize;
    peakUsedBytes = max_(usedBytes, peakUsedBytes);
    for (unsigned int i = 0; i < arenaCount; ++i) {
        void* memory = mspace_realloc(arenas[i].space, pointer, size);
        if (memory)
            return memory;
    }
    systemBytes = max_(systemBytes + size - oldSize, peakSystemBytes);
    return realloc(pointer, size);
}
