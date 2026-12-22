// Reconstructed from Miami retail assembly.
// Fixed-buffer pools: allocate from the buffer while it has room, otherwise
// fall back to CustomAlloc.

void* CustomAlloc(unsigned int size);

struct SSegmentExt {
    static void* Alloc();

    static int sWatermark;
    static char sBuffer[];
    static char* sEndBuffer;
    static int sOffset;
};

struct CollisionBodyDef {
    static void* Alloc();

    static int sWatermark;
    static char sBuffer[];
    static char* sEndBuffer;
    static int sOffset;
};

struct Box2DUserInfo {
    static void* Alloc();

    static int sWatermark;
    static char sBuffer[];
    static char* sEndBuffer;
    static int sOffset;
};

void* SSegmentExt::Alloc()
{
    ++sWatermark;
    char* p = sBuffer + sOffset;
    if (p + 24 < sEndBuffer) {
        sOffset += 24;
        return p;
    }
    return CustomAlloc(24);
}

void* CollisionBodyDef::Alloc()
{
    ++sWatermark;
    char* p = sBuffer + sOffset;
    if (p + 128 < sEndBuffer) {
        sOffset += 128;
        return p;
    }
    return CustomAlloc(128);
}

void* Box2DUserInfo::Alloc()
{
    ++sWatermark;
    char* p = sBuffer + sOffset;
    if (p + 36 < sEndBuffer) {
        sOffset += 36;
        return p;
    }
    return CustomAlloc(36);
}
