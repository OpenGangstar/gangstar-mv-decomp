// Reconstructed from Miami retail assembly.
// Fixed-buffer pools: Free hands only out-of-pool pointers to CustomFree.

void CustomFree(void* pointer, int flags);

extern int gNumSegments;

struct SSegmentExt {
    SSegmentExt();
    static void Free(void* pointer);

    static char sBuffer[];
    static char* sEndBuffer;

    short unknown0;
    short unknown2;
    int unknown4;
    int unknown8;
    int unknown12;
    int unknown16;
    int unknown20;
};

struct CollisionBodyDef {
    static void Free(void* pointer);

    static char sBuffer[];
    static char* sEndBuffer;
};

struct Box2DUserInfo {
    static void Free(void* pointer);

    static char sBuffer[];
    static char* sEndBuffer;
};

SSegmentExt::SSegmentExt()
    : unknown0(0), unknown2(0), unknown4(0), unknown8(0), unknown12(0), unknown16(0),
      unknown20(0)
{
    ++gNumSegments;
}

void SSegmentExt::Free(void* pointer)
{
    if (static_cast<char*>(pointer) < sBuffer || static_cast<char*>(pointer) >= sEndBuffer)
        CustomFree(pointer, 0);
}

void CollisionBodyDef::Free(void* pointer)
{
    if (static_cast<char*>(pointer) < sBuffer || static_cast<char*>(pointer) >= sEndBuffer)
        CustomFree(pointer, 0);
}

void Box2DUserInfo::Free(void* pointer)
{
    if (static_cast<char*>(pointer) < sBuffer || static_cast<char*>(pointer) >= sEndBuffer)
        CustomFree(pointer, 0);
}
