// Reconstructed from Miami retail assembly. MemMgr owns up to N dlmalloc
// spaces (12-byte records from +4: backing block, size, mspace) counted at
// +196; destruction releases them newest first.

extern "C" {
void free(void* block);
unsigned int destroy_mspace(void* space);
}

class MemMgr {
public:
    ~MemMgr();

private:
    struct Space {
        void* block;   // +0
        unsigned int size;
        void* mspace;  // +8
    };

    int unknown0;
    Space spaces[16];  // +4
    int spaceCount;    // +196
};

MemMgr::~MemMgr()
{
    for (int i = spaceCount - 1; i >= 0; --i) {
        destroy_mspace(spaces[i].mspace);
        free(spaces[i].block);
    }
    spaceCount = 0;
}
