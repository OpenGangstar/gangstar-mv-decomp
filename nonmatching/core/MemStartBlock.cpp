// Reconstructed from Miami retail assembly.
// Opens the next memory block, on a caller buffer or on fresh memory
// (memory.cpp), and makes it current.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

struct MemBlock {
    char* base;                 // +0x00
    unsigned int capacity;      // +0x04
    unsigned int used;          // +0x08
    unsigned int overflow;      // +0x0c
    bool unknown10;             // +0x10
    bool ownsMemory;            // +0x11
};

extern int gNumBlocks;
extern MemBlock gBlocks[16];
extern MemBlock* gCurrentBlock;

MemBlock* StartBlock(unsigned int size, char* buffer)
{
    int index = gNumBlocks;
    MemBlock* block = &gBlocks[index];
    gNumBlocks = index + 1;
    if (buffer) {
        gBlocks[index].base = buffer;
        block->ownsMemory = false;
    } else {
        block->base = static_cast<char*>(CustomAlloc(size,
            "..\\..\\..\\project_vs2008/..\\sources\\Utils\\memory.cpp", 69, 0));
        block->ownsMemory = true;
    }
    gBlocks[index].used = 0;
    gBlocks[index].overflow = 0;
    gBlocks[index].capacity = size;
    gCurrentBlock = block;
    return block;
}
