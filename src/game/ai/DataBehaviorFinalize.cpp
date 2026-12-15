// Reconstructed from Miami retail assembly (no WCH counterpart).
// Both loaded-data records keep a count at +0x08 and an array at +0x0c.

namespace Data {

class IBehavior {
public:
    void finalize();

private:
    unsigned char unknown00[0x08];
    int count;      // +0x08
    int* items;     // +0x0c
};

class BehaviorChild {
public:
    void finalize();

private:
    unsigned char unknown00[0x08];
    int count;      // +0x08
    int* items;     // +0x0c
};

void IBehavior::finalize()
{
    if (items) {
        delete[] items;
        items = 0;
        count = 0;
    }
}

void BehaviorChild::finalize()
{
    if (items) {
        delete[] items;
        items = 0;
        count = 0;
    }
}

}
