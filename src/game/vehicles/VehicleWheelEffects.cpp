// Reconstructed from Miami retail assembly (Vehicle water test and per-wheel
// tire smoke / trail arrays). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores.

void* CustomAlloc(unsigned int size, const char* file, int line, int pool);

class TireSmoke;
class Trail;

struct PhysicMaterial {
    unsigned short type;
};

class PhysicAttributes {
public:
    static int MATERIAL_TYPE_WATER;

    unsigned char unknown0[0x30];
    PhysicMaterial* material; // +0x30
};

struct VehicleWheel {
    unsigned char unknown0[0x4];
    TireSmoke* tireSmoke;     // +0x4
    unsigned char unknown8[0x44 - 0x8];
    Trail* trail;             // +0x44
    unsigned char unknown48[0x48 - 0x48];
};

class Vehicle {
public:
    bool isOnWater() const;
    TireSmoke** getTireSmoke() const;
    Trail** getTrails() const;

    unsigned char unknown0[0x18];
    PhysicAttributes* physicAttributes; // +0x18
    unsigned char unknown1c[0x84 - 0x1c];
    int wheelCount;                     // +0x84
    VehicleWheel* wheels;               // +0x88
};

bool Vehicle::isOnWater() const
{
    return physicAttributes->material->type == PhysicAttributes::MATERIAL_TYPE_WATER;
}

TireSmoke** Vehicle::getTireSmoke() const
{
    TireSmoke** smoke = (TireSmoke**)CustomAlloc(wheelCount * sizeof(TireSmoke*),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1818, 2);
    for (int i = 0; i < wheelCount; ++i)
        smoke[i] = wheels[i].tireSmoke;
    return smoke;
}

Trail** Vehicle::getTrails() const
{
    Trail** trails = (Trail**)CustomAlloc(wheelCount * sizeof(Trail*),
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1806, 2);
    for (int i = 0; i < wheelCount; ++i)
        trails[i] = wheels[i].trail;
    return trails;
}
