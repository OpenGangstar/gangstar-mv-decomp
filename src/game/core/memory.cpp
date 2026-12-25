// Reconstructed from Miami retail assembly.
// Retail translation unit memory.cpp (file symbol 109), merged from the
// former memory-wrappers, memory-front-ends, memory-glitch-new and
// memmgr-free units and misc-2's memory units (MemMgr::Alloc, MemBlock,
// CustomAlloc/CustomFree and the tagged front ends).
// Allocation front ends route through the active memory block when one is
// open, otherwise through the global memory manager. MemMgr serves requests
// from its dlmalloc mspaces in order and falls back to the system heap.
// MemMgr::Free/Alloc/Realloc are retail WEAK (inline header members). MemMgr::~MemMgr (WEAK,
// referenced only by the open GetMemMgr, absorbed from memmgr-destructor) is kept_weak:
// __attribute__((used)) emits it until GetMemMgr is matched.

extern "C" {
typedef void* mspace;
void* mspace_malloc(mspace space, unsigned int size);
unsigned int mspace_usable_size(const void* pointer);
void mspace_free(mspace space, void* pointer);
void* malloc(unsigned int size);
unsigned int malloc_usable_size(const void* pointer);
void free(void* pointer);
unsigned int destroy_mspace(mspace space);
void* mspace_realloc(mspace space, void* pointer, unsigned int size);
void* realloc(void* pointer, unsigned int size);
}

namespace swf {
enum MemHint { MemHintDefault, MemHintForce32Bit = 0x7fffffff };
}
namespace vox {
enum VoxMemHint { VoxMemHintDefault };
}
namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT, EMH_FORCE_32BIT = 0x7fffffff };
}
}
namespace glf {
template <typename T>
T RoundUp(T value, unsigned int alignment);
}

template <class T> inline T max_(T a, T b)
{
    return a < b ? b : a;
}

struct MemArena {
    char* base;         // +0
    unsigned int size;  // +4
    mspace space;       // +8
};

class MemMgr {
public:
    void Free(void* pointer);
    void* Alloc(unsigned int size, const char* file, int line);
    void* Realloc(void* pointer, unsigned int size, const char* file, int line);
    __attribute__((used)) ~MemMgr();

    void* unknown0;
    MemArena arenas[16];            // +0x04
    unsigned int arenaCount;        // +0xc4
    unsigned int allocationCount;   // +0xc8
    unsigned int usedBytes;         // +0xcc
    unsigned int peakUsedBytes;     // +0xd0
    unsigned int systemBytes;       // +0xd4
    unsigned int peakSystemBytes;   // +0xd8
    unsigned int largestRequest;    // +0xdc
};

class MemBlock {
public:
    void Free(void* pointer);
    void* Alloc(unsigned int size, const char* file, int line, int hint);

    char* base;                 // +0x00
    unsigned int capacity;      // +0x04
    unsigned int used;          // +0x08
    unsigned int overflow;      // +0x0c
};

struct StaticBlock {
    char* start;
    int size;
    int unknown8;
    int unknownC;
    bool unknown10;     // +0x10
    bool ownsMemory;    // +0x11
};

struct MemStat {
    int allocatedBytes;
    int allocationCount;
};

MemMgr* GetMemMgr();
void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void CustomFree(void* pointer, int hint);
void* CustomRealloc(void* pointer, unsigned int size, const char* file, int line);
void* GlitchRealloc(void* pointer, unsigned int size, glitch::memory::E_MEMORY_HINT hint, int,
    const char* file, int line);
void* SwfAlloc(unsigned int size, swf::MemHint hint, const char* file, int line);
void* MyGlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, const char* file, int line);
void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, int tag, const char* file,
    int line);
void GlitchFree(void* pointer);

// Retail merges these into one .rodata.str1.4 block (0x5b72a4); named
// arrays let each one be placed at its retail address.
static const char kMemoryFile[] = "..\\..\\..\\project_vs2008/..\\sources\\Utils\\memory.cpp";
static const char kGlitchInternalNew[] = "glitch internal_new ";
static const char kUntrappedAlloc[] = "untrapped alloc memory.cpp";

extern char gEmptyChar;
extern MemBlock* gCurrentBlock;
extern unsigned int gNumBlocks;
extern StaticBlock gBlocks[];

void EndBlock(MemBlock*)
{
    gCurrentBlock = 0;
}

int GetSystemAllocatedMemory()
{
    return 0;
}

void InitMemory()
{
}

void DebugDisplayLeaks(bool, const char*, const char*)
{
}

inline void MemMgr::Free(void* pointer)
{
    if (pointer == &gEmptyChar)
        return;
    if (pointer)
        --allocationCount;
    MemArena* found = 0;
    for (unsigned int i = 0; i < arenaCount; ++i) {
        MemArena* pool = &arenas[i];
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
        systemBytes -= size;
        free(pointer);
    }
    usedBytes -= size;
}

inline void* MemMgr::Alloc(unsigned int size, const char*, int)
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

inline void* MemMgr::Realloc(void* pointer, unsigned int size, const char*, int)
{
    largestRequest = max_(size, largestRequest);
    const unsigned int oldSize = pointer ? malloc_usable_size(pointer) : 0;
    const int delta = static_cast<int>(size) - static_cast<int>(oldSize);
    usedBytes += delta;
    peakUsedBytes = max_(usedBytes, peakUsedBytes);
    for (unsigned int i = 0; i < arenaCount; ++i) {
        void* memory = mspace_realloc(arenas[i].space, pointer, size);
        if (memory)
            return memory;
    }
    systemBytes += size - oldSize;
    systemBytes = max_(systemBytes, peakSystemBytes);
    return realloc(pointer, size);
}

// Releases the arenas newest first.
inline MemMgr::~MemMgr()
{
    for (int i = arenaCount - 1; i >= 0; --i) {
        destroy_mspace(arenas[i].space);
        free(arenas[i].base);
    }
    arenaCount = 0;
}

static inline bool IsStaticPointer(void* pointer)
{
    for (unsigned int i = 0; i < gNumBlocks; i++) {
        if (pointer >= gBlocks[i].start && pointer < gBlocks[i].start + gBlocks[i].size)
            return true;
    }
    return false;
}

void CustomFree(void* pointer, int hint)
{
    if (!pointer)
        return;
    if (gCurrentBlock) {
        gCurrentBlock->Free(pointer);
        return;
    }
    if (!IsStaticPointer(pointer))
        GetMemMgr()->Free(pointer);
}

void operator delete[](void* pointer) throw()
{
    CustomFree(pointer, 0);
}

void operator delete(void* pointer) throw()
{
    CustomFree(pointer, 0);
}

void VoxFree(void* pointer)
{
    CustomFree(pointer, 0);
}

void SwfFree(void* pointer)
{
    CustomFree(pointer, 0);
}

void GlitchFree(void* pointer)
{
    CustomFree(pointer, 0);
}

void operator delete[](void* pointer, int, int, const char*, int)
{
    GlitchFree(pointer);
}

void operator delete(void* pointer, int, int, const char*, int)
{
    GlitchFree(pointer);
}

void MemBlock::Free(void* ptr)
{
    unsigned int address = (unsigned int)ptr;
    if (address < (unsigned int)base || address > (unsigned int)base + capacity) {
        gCurrentBlock = 0;
        CustomFree(ptr, 0);
        gCurrentBlock = this;
    }
}

void* CustomRealloc(void* pointer, unsigned int size, const char* file, int line)
{
    return GetMemMgr()->Realloc(pointer, size, file, line);
}

void* GlitchRealloc(void* pointer, unsigned int size, glitch::memory::E_MEMORY_HINT, int,
    const char* file, int line)
{
    return CustomRealloc(pointer, size, file, line);
}

void* GlitchRealloc(void* pointer, unsigned int size, glitch::memory::E_MEMORY_HINT hint)
{
    return GlitchRealloc(pointer, size, hint, 0, kMemoryFile, 840);
}

void PrintMemStats()
{
    GetMemMgr();
}

void UpdateMemValues()
{
    GetMemMgr();
}

void GetMemStat(MemStat& stat)
{
    MemMgr* manager = GetMemMgr();
    stat.allocationCount = manager->usedBytes;
    stat.allocatedBytes = manager->allocationCount;
}

void* CustomAlloc(unsigned int size, const char* file, int line, int hint)
{
    if (!size)
        return 0;
    if (gCurrentBlock)
        return gCurrentBlock->Alloc(size, file, line, hint);
    return GetMemMgr()->Alloc(size, file, line);
}

void* MemBlock::Alloc(unsigned int size, const char* file, int line, int)
{
    void* result;
    if (size + used >= capacity) {
        overflow += size;
        gCurrentBlock = 0;
        result = CustomAlloc(size, file, line, 0);
        gCurrentBlock = this;
    } else {
        result = base + used;
        used += glf::RoundUp<unsigned int>(size, 4);
    }
    return result;
}

void* VoxAlloc(unsigned int size)
{
    return CustomAlloc(size, kMemoryFile, 907, 0);
}

void* VoxAlloc(unsigned int size, vox::VoxMemHint, const char* file, const char*, int line)
{
    return CustomAlloc(size, file, line, 0);
}

void* VoxAlloc(unsigned int size, const char* file, const char*, int line)
{
    return CustomAlloc(size, file, line, 0);
}

void* SwfAlloc(unsigned int size, swf::MemHint, const char* file, int line)
{
    return CustomAlloc(size, file, line, 0);
}

void* SwfAlloc(unsigned int size, swf::MemHint hint)
{
    return SwfAlloc(size, hint, kMemoryFile, 870);
}

// Retail loads the GOT base here and does not use it. That is what a test of a global leaves when both
// arms make the same call: GCC merges the arms after register allocation and drops the test. Which
// global retail tested is not known.
void* MyGlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT, const char* file, int line)
{
    if (gCurrentBlock)
        return CustomAlloc(size, file, line, 0);
    return CustomAlloc(size, file, line, 0);
}

void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint)
{
    return MyGlitchAlloc(size, hint, kGlitchInternalNew, 0);
}

void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, int, const char* file, int line)
{
    return MyGlitchAlloc(size, hint, file, line);
}

void* operator new[](unsigned int size, int hint, int tag, const char* file, int line)
{
    return GlitchAlloc(size, static_cast<glitch::memory::E_MEMORY_HINT>(hint), tag, file, line);
}

void* operator new(unsigned int size, int hint, int tag, const char* file, int line)
{
    return GlitchAlloc(size, static_cast<glitch::memory::E_MEMORY_HINT>(hint), tag, file, line);
}

void* CustomAlloc(unsigned int size)
{
    return CustomAlloc(size, kUntrappedAlloc, 646, 0);
}

void* operator new[](unsigned int size)
{
    return CustomAlloc(size);
}

void* operator new(unsigned int size)
{
    return CustomAlloc(size);
}

void* VoxAlloc(unsigned int size, vox::VoxMemHint)
{
    return CustomAlloc(size);
}

// Opens the next memory block, on fresh memory or on the caller's buffer, and makes it current.
MemBlock* StartBlock(unsigned int size, char* buffer)
{
    int index = gNumBlocks;
    StaticBlock* block = &gBlocks[index];
    gNumBlocks = index + 1;
    if (!buffer) {
        block->start = static_cast<char*>(CustomAlloc(size, kMemoryFile, 69, 0));
        block->ownsMemory = true;
    } else {
        block->start = buffer;
        block->ownsMemory = false;
    }
    gBlocks[index].unknown8 = 0;
    gBlocks[index].unknownC = 0;
    gBlocks[index].size = size;
    gCurrentBlock = reinterpret_cast<MemBlock*>(block);
    return reinterpret_cast<MemBlock*>(block);
}
