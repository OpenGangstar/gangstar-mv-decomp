// Reconstructed from Miami retail assembly (no WCH counterpart).
// Data::Behavior owns an array of polymorphic 24-byte child records
// (+0x10 count, +0x14 array) and three plain arrays.

namespace Data {

class IBehavior {
public:
    virtual ~IBehavior();
};

class BehaviorChildRecord : public IBehavior {
private:
    unsigned char unknown04[0x18 - 0x04];
};

class Behavior {
public:
    void finalize();

private:
    unsigned char unknown00[0x08];
    int conditionCount;                 // +0x08
    int* conditions;                    // +0x0c
    int childCount;                     // +0x10
    BehaviorChildRecord* children;      // +0x14
    unsigned char unknown18[0x1c - 0x18];
    int enterCount;                     // +0x1c
    int* enterItems;                    // +0x20
    int exitCount;                      // +0x24
    int* exitItems;                     // +0x28
};

void Behavior::finalize()
{
    if (children) {
        delete[] children;
        children = 0;
        childCount = 0;
    }
    if (enterItems) {
        delete[] enterItems;
        enterItems = 0;
        enterCount = 0;
    }
    if (exitItems) {
        delete[] exitItems;
        exitItems = 0;
        exitCount = 0;
    }
    if (conditions) {
        delete[] conditions;
        conditions = 0;
        conditionCount = 0;
    }
}

}
