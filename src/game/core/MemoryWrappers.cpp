// Reconstructed from Miami retail assembly.
// Thin allocation front ends that forward to the shared memory manager.
// CustomFree's second argument is always zero here.

namespace swf {
enum MemHint { MemHintDefault };
}

void CustomFree(void* pointer, int hint);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

class MemMgr {
public:
    void* Realloc(void* pointer, unsigned int size, const char* file, int line);

    unsigned char unknown0[200];
    int allocatedBytes;             // +0xc8
    int allocationCount;            // +0xcc
};

MemMgr* GetMemMgr();

struct MemStat {
    int allocatedBytes;
    int allocationCount;
};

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

void* CustomRealloc(void* pointer, unsigned int size, const char* file, int line)
{
    return GetMemMgr()->Realloc(pointer, size, file, line);
}

void GetMemStat(MemStat& stat)
{
    MemMgr* manager = GetMemMgr();
    stat.allocationCount = manager->allocationCount;
    stat.allocatedBytes = manager->allocatedBytes;
}

void* SwfAlloc(unsigned int size, swf::MemHint, const char* file, int line)
{
    return CustomAlloc(size, file, line, 0);
}
