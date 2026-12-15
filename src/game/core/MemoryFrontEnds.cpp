// Reconstructed from Miami retail assembly.
// Allocation front ends for the Vox, Glitch and game allocators. Source
// file, tag and hint arguments that the retail build ignores are unnamed.

namespace vox {
enum VoxMemHint { VoxMemHintDefault };
}
namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT, EMH_FORCE_32BIT = 0x7fffffff };
}
}

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void* CustomRealloc(void* pointer, unsigned int size, const char* file, int line);
void* MyGlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, const char* file, int line);
void GlitchFree(void* pointer);

class MemMgr;
MemMgr* GetMemMgr();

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

void operator delete[](void* pointer, int, int, const char*, int)
{
    GlitchFree(pointer);
}

void operator delete(void* pointer, int, int, const char*, int)
{
    GlitchFree(pointer);
}

void* GlitchRealloc(void* pointer, unsigned int size, glitch::memory::E_MEMORY_HINT, int,
    const char* file, int line)
{
    return CustomRealloc(pointer, size, file, line);
}

// Statistics are compiled out; only the manager lookup remains.
void PrintMemStats()
{
    GetMemMgr();
}

void UpdateMemValues()
{
    GetMemMgr();
}

void* VoxAlloc(unsigned int size, vox::VoxMemHint, const char* file, const char*, int line)
{
    return CustomAlloc(size, file, line, 0);
}

void* VoxAlloc(unsigned int size, const char* file, const char*, int line)
{
    return CustomAlloc(size, file, line, 0);
}

void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint, int, const char* file, int line)
{
    return MyGlitchAlloc(size, hint, file, line);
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

void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}
