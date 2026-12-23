// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (Vehicle::UpdateCarTireTrails) and
// src/game/world/Trail.h (Trail::SetColor). See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami iterates the wheel records instead of four
// fixed wheels and gates on the virtual at +0x138.

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d<T> operator+(const vector3d<T>& other) const
    {
        return vector3d<T>(X + other.X, Y + other.Y, Z + other.Z);
    }

    T X;
    T Y;
    T Z;
};
} }

class Trail {
public:
    void SetColor(unsigned char alpha)
    {
        color[3] = alpha;
        color[0] = color[1] = color[2] = 0;
    }
    void Update(glitch::core::vector3d<float>& position, glitch::core::vector3d<float>& up, bool);

private:
    unsigned char unknown0[0x40];
    unsigned char color[4]; // +0x40
};

class TrailMgr {
public:
    Trail* AllocTrail();
};

class GS3DStuff {
public:
    static TrailMgr* GetTrailMgr();
};

// 72-byte wheel record.
struct VehicleWheel {
    unsigned char unknown0[0x0c];
    glitch::core::vector3d<float> position; // +0x0c
    unsigned char unknown18[0x34 - 0x18];
    bool onGround;                          // +0x34
    unsigned char unknown35[0x44 - 0x35];
    Trail* trail;                           // +0x44
};

class Vehicle {
public:
    void UpdateCarTireTrails(int, int alpha);

    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual void slot77();
    virtual bool canShowTrails(); // +0x138, name inferred from use

private:
    unsigned char unknown4[0x64 - 4];
    int unknown64;                   // +0x64
    unsigned char unknown68[0x84 - 0x68];
    int wheelCount;                  // +0x84
    VehicleWheel* wheels;            // +0x88
    unsigned char unknown8c[0x180 - 0x8c];
    unsigned int flags180;           // +0x180
    unsigned char unknown184[0x264 - 0x184];
    float skidAmount;                // +0x264
};

void Vehicle::UpdateCarTireTrails(int, int alpha)
{
    if (!canShowTrails())
        return;

    for (int i = 0; i < wheelCount; i++) {
        const unsigned char shade = static_cast<unsigned char>(alpha);
        if (wheels[i].onGround && (skidAmount > 0.0f || ((flags180 & 2u) && unknown64 == 1))) {
            if (!wheels[i].trail) {
                wheels[i].trail = GS3DStuff::GetTrailMgr()->AllocTrail();
                if (!wheels[i].trail)
                    continue;
            }
            glitch::core::vector3d<float> up(0.0f, 0.0f, 1.0f);
            wheels[i].trail->SetColor(shade);
            glitch::core::vector3d<float> position = wheels[i].position + glitch::core::vector3d<float>(0.0f, 0.0f, 3.0f);
            wheels[i].trail->Update(position, up, false);
        }
    }
}
