// Reconstructed from Miami retail assembly.
// Retail translation unit memory.cpp (file symbol 109), merged from the
// former memory-wrappers, memory-front-ends, memory-glitch-new and
// memmgr-free units and misc-2's memory units (MemMgr::Alloc, MemBlock,
// CustomAlloc/CustomFree and the tagged front ends).
// Allocation front ends route through the active memory block when one is
// open, otherwise through the global memory manager. MemMgr serves requests
// from its dlmalloc mspaces in order and falls back to the system heap.
// MemMgr::Free/Alloc/Realloc and ~MemMgr are retail WEAK (inline header members). GetMemMgr
// registers the destructor with __aeabi_atexit.

// Shared header static; its dynamic initialisation is part of the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" {
typedef void* mspace;
mspace create_mspace_with_base(void* base, unsigned int capacity, int locked);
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

class Console {
public:
    static void Println(const char* format, ...);
};

class Mutex {
public:
    Mutex();
    ~Mutex();

private:
    int unknown0[12];
};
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

// Keeps an initialised global in GCC's default per-object section, so that it links at its own address.
#define OWN_DATA_SECTION(symbol) __attribute__((section(".data." symbol)))
OWN_DATA_SECTION("gTrackMem") bool gTrackMem = true;
extern bool g_useDlMalloc;

// Inferred: the counters are cleared by an inline constructor of their own. Its return label ends the
// block after __cxa_guard_acquire in GetMemMgr, which decides the branch estimates there.
struct MemMgrState {
    MemMgrState()
        : arenaCount(0), allocationCount(0), usedBytes(0), peakUsedBytes(0), systemBytes(0),
          peakSystemBytes(0), largestRequest(0), arenaBytes(0)
    {
    }

    void* unknown0;
    MemArena arenas[16];            // +0x04
    unsigned int arenaCount;        // +0xc4
    unsigned int allocationCount;   // +0xc8
    unsigned int usedBytes;         // +0xcc
    unsigned int peakUsedBytes;     // +0xd0
    unsigned int systemBytes;       // +0xd4
    unsigned int peakSystemBytes;   // +0xd8
    unsigned int largestRequest;    // +0xdc
    unsigned int arenaBytes;        // +0xe0
};

class MemMgr : public MemMgrState {
public:
    MemMgr() { ReserveArenas(); }
    void ReserveArenas();
    void Free(void* pointer);
    void* Alloc(unsigned int size, const char* file, int line);
    void* Realloc(void* pointer, unsigned int size, const char* file, int line);
    ~MemMgr();
};

// Inferred: an int accessor, compared with "> 0", gives the branch estimate that retail's registers
// need. A plain test of the flag has the same instructions.
inline int isDlMallocEnabled()
{
    return g_useDlMalloc;
}

// With dlmalloc enabled, reserves up to 30 MB as mspaces of at most 10 MB each. After a failed
// malloc it retries with an arena 512 KB smaller.
inline void MemMgr::ReserveArenas()
{
    const int enabled = isDlMallocEnabled();
    if (enabled > 0) {
        const unsigned int totalLimit = 30 * 1024 * 1024;
        unsigned int arenaLimit = 10 * 1024 * 1024;
        unsigned int reserved = 0;
        while (reserved < totalLimit) {
            unsigned int size = totalLimit - reserved;
            if (size > arenaLimit)
                size = arenaLimit;
            void* base = malloc(size);
            if (base) {
                if (size > 1024.0f)
                    glf::Console::Println("one pool of %f mb", size / (1024.0f * 1024.0f));
                else
                    glf::Console::Println("one pool of %f kb", size / 1024.0f);
                arenaBytes += size;
                MemArena& arena = arenas[arenaCount++];
                arena.space = create_mspace_with_base(base, size, 0);
                arena.base = static_cast<char*>(base);
                arena.size = size;
                reserved += size;
            } else {
                arenaLimit -= 512 * 1024;
            }
        }
    }
}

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

// The path of this file as retail passes it to the tracking allocators.
#define MEMORY_FILE "..\\..\\..\\project_vs2008/..\\sources\\Utils\\memory.cpp"

extern char gEmptyChar;
extern MemBlock* gCurrentBlock;
extern unsigned int gNumBlocks;
extern StaticBlock gBlocks[16];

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

MemMgr* GetMemMgr()
{
    static MemMgr sMemMgr;
    return &sMemMgr;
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
    return GlitchRealloc(pointer, size, hint, 0, MEMORY_FILE, 840);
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
    return CustomAlloc(size, MEMORY_FILE, 907, 0);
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
    return SwfAlloc(size, hint, MEMORY_FILE, 870);
}

// Defined ahead of its retail address: GCC outputs these functions in reverse, and retail's string
// pool has the text of GlitchAlloc before this one.
void* CustomAlloc(unsigned int size)
{
    return CustomAlloc(size, "untrapped alloc memory.cpp", 646, 0);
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
    return MyGlitchAlloc(size, hint, "glitch internal_new ", 0);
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
        block->start = static_cast<char*>(CustomAlloc(size, MEMORY_FILE, 69, 0));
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

char* pTemp = new char[200];
unsigned int gNumBlocks;
StaticBlock gBlocks[16];
MemBlock* gCurrentBlock;
glf::Mutex gMemoryMutex;
bool g_useDlMalloc;
