// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: two cleared words at +0/+4, index -1 at +40 and a
// cleared count at +0x98c.

class DestructibleInfo {
public:
    void Init();
    void Deinit();

private:
    int unknown0;                 // +0
    int unknown4;                 // +4
    unsigned char unknown8[32];
    int index;                    // +40
    unsigned char unknown44[0x98c - 44];
    int count;                    // +0x98c
};

void DestructibleInfo::Init()
{
    unknown0 = 0;
    unknown4 = 0;
    index = -1;
    count = 0;
}

void DestructibleInfo::Deinit() {}
