// Reconstructed from Miami retail assembly.
// MemMgr::Free releases a block to whichever pool owns it:
// - &gEmptyChar (the shared empty allocation) is ignored;
// - a block inside one of the mspace pools goes back through mspace_free;
// - any other block goes to the system heap through free(), which also
//   lowers the heap-usage counter.
// Every freed block lowers the live-allocation count and the total-usage
// counter by its usable size. The match needs the owning pool to be found
// first and a single size variable shared by both paths. Field names are
// placeholders. Retail binds Free WEAK.

extern "C" {
unsigned int malloc_usable_size(const void* pointer);
void free(void* pointer);
unsigned int mspace_usable_size(const void* pointer);
void mspace_free(void* space, void* pointer);
}

extern char gEmptyChar;

struct MemPool {
    char* base;        // +0
    unsigned int size; // +4
    void* space;       // +8
};

class MemMgr {
public:
    void Free(void* pointer) __attribute__((weak));

    int unknown0;
    MemPool pools[16];          // +4
    unsigned int poolCount;     // +196
    int allocationCount;        // +200
    int usedBytes;              // +204
    int unknown208;
    int heapBytes;              // +212
};

void MemMgr::Free(void* pointer)
{
    if (pointer == &gEmptyChar)
        return;
    if (pointer)
        --allocationCount;
    MemPool* found = 0;
    for (unsigned int i = 0; i < poolCount; ++i) {
        MemPool* pool = &pools[i];
        int offset = static_cast<char*>(pointer) - pool->base;
        if (offset >= 0 && static_cast<unsigned int>(offset) < pool->size) {
            found = pool;
            break;
        }
    }
    int size;
    if (found) {
        size = mspace_usable_size(pointer);
        mspace_free(found->space, pointer);
    } else {
        size = malloc_usable_size(pointer);
        heapBytes -= size;
        free(pointer);
    }
    usedBytes -= size;
}
