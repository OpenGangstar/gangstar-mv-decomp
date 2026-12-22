// Reconstructed from Miami retail assembly.
// GetMemMgr returns the function-local static memory manager. Its inline
// constructor runs on first use, under the C++ static guard. It clears the
// counters. When g_useDlMalloc is set, it reserves up to 30 MB of malloc
// memory as dlmalloc mspaces, in pools of at most 10 MB. After a failed
// malloc it retries with a pool 512 KB smaller. Each pool's size is logged
// in mb when it is over 1024 bytes, otherwise in kb. Pool layout as in
// MemMgrFree.cpp. Field names are placeholders.

extern "C" {
void* malloc(unsigned int size);
void* create_mspace_with_base(void* base, unsigned int capacity, int locked);
}

namespace glf {
class Console {
public:
    static void Println(const char* format, ...);
};
}

extern bool g_useDlMalloc;

struct MemPool {
    char* base;        // +0
    unsigned int size; // +4
    void* space;       // +8
};

class MemMgr {
public:
    MemMgr()
        : poolCount(0), allocationCount(0), usedBytes(0), unknown208(0), heapBytes(0), unknown216(0),
          unknown220(0), poolBytes(0)
    {
        if (!g_useDlMalloc)
            return;
        const unsigned int totalLimit = 30 * 1024 * 1024;
        unsigned int poolLimit = 10 * 1024 * 1024;
        unsigned int reserved = 0;
        do {
            unsigned int size = totalLimit - reserved;
            if (size > poolLimit)
                size = poolLimit;
            char* base = static_cast<char*>(malloc(size));
            if (base == 0) {
                poolLimit -= 512 * 1024;
            } else {
                const float bytes = static_cast<float>(size);
                if (bytes > 1024.0f)
                    glf::Console::Println("one pool of %f mb", bytes * (1.0f / (1024.0f * 1024.0f)));
                else
                    glf::Console::Println("one pool of %f kb", bytes * (1.0f / 1024.0f));
                poolBytes += size;
                const unsigned int index = poolCount++;
                pools[index].space = create_mspace_with_base(base, size, 0);
                pools[index].base = base;
                pools[index].size = size;
                reserved += size;
            }
        } while (reserved < totalLimit);
    }
    ~MemMgr();

    int unknown0;
    MemPool pools[16];          // +4
    unsigned int poolCount;     // +196
    int allocationCount;        // +200
    int usedBytes;              // +204
    int unknown208;
    int heapBytes;              // +212
    int unknown216;
    int unknown220;
    unsigned int poolBytes;     // +224
};

MemMgr* GetMemMgr()
{
    static MemMgr sMemMgr;
    return &sMemMgr;
}
