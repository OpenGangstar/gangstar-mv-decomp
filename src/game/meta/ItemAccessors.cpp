// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

class Item {
public:
    void unlock();
    int getId() const;

    unsigned char unknown0[0x54];
    unsigned int unlockThreshold;   // +0x54
    unsigned int unlockProgress;    // +0x58
    unsigned char unknown92[0x68 - 0x5c];
    int id;                         // +0x68
};

void Item::unlock() { unlockProgress = unlockThreshold; }

int Item::getId() const { return id; }
