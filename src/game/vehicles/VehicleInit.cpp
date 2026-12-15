// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::init). See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami resets more state than WCH; fields and
// order follow the Miami retail stores. Field types (float vs int) are
// inferred from which zero register retail uses.

class b2Body;

// 72-byte wheel record; only the flag at +0x34 is observed here.
struct VehicleWheel {
    unsigned char unknown[0x34];
    bool flag34;             // +0x34
    unsigned char unknown35[72 - 0x35];
};

class Vehicle {
public:
    void init();

    class LightNodeInfo {
    public:
        void SetVisible(bool visible);
    };

private:
    void CreateBody();
    void repair(bool);
    void SetUv(bool);

    unsigned char unknown0[0x84];
    int wheelCount;                  // +0x84
    VehicleWheel* wheels;            // +0x88
    unsigned char unknown8c[0x114 - 0x8c];
    int unknown114;                  // +0x114
    unsigned char unknown118[0x125 - 0x118];
    bool unknown125;                 // +0x125
    unsigned char unknown126[0x180 - 0x126];
    unsigned int flags180;           // +0x180
    unsigned char unknown184[0x1a8 - 0x184];
    bool unknown1a8;                 // +0x1a8
    unsigned char unknown1a9[0x225 - 0x1a9];
    bool unknown225;                 // +0x225
    bool unknown226;                 // +0x226
    unsigned char unknown227[0x250 - 0x227];
    b2Body* collisionBody;           // +0x250
    unsigned char unknown254[0x29c - 0x254];
    int unknown29c;                  // +0x29c
    int unknown2a0;                  // +0x2a0
    int unknown2a4;                  // +0x2a4
    unsigned char unknown2a8[0x2ac - 0x2a8];
    bool hornPlaying;                // +0x2ac
    unsigned char unknown2ad[0x2b4 - 0x2ad];
    bool unknown2b4;                 // +0x2b4
    unsigned char unknown2b5[0x2f0 - 0x2b5];
    LightNodeInfo lights;            // +0x2f0
    unsigned char unknown2f1[0x3a4 - 0x2f1];
    int unknown3a4;                  // +0x3a4
    unsigned char unknown3a8[0x3d4 - 0x3a8];
    float unknown3d4;                // +0x3d4
    unsigned char unknown3d8[0x3e4 - 0x3d8];
    float unknown3e4;                // +0x3e4
};

void Vehicle::init()
{
    if (!collisionBody)
        CreateBody();

    for (int i = 0; i < wheelCount; i++)
        wheels[i].flag34 = false;

    unknown3e4 = 0.0f;
    unknown225 = false;
    unknown226 = false;
    unknown2a4 = 0;
    hornPlaying = false;
    unknown2b4 = false;
    unknown3a4 = 0;
    unknown3d4 = 0.0f;
    const int restored = unknown2a0;
    if (!(flags180 & (1u << 29)))
        unknown29c = restored;
    repair(false);
    unknown1a8 = true;
    unknown125 = false;
    SetUv(false);
    unknown114 = 0;
    lights.SetVisible(false);
}
