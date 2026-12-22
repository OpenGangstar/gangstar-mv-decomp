// Molotov constructor and Molotov::Load.
// Reconstructed from Miami retail assembly.
// Partial Miami ABI views only; field names are provisional. Each class
// declares an undefined virtual first, so no vtable is emitted (retail reaches
// them through the GOT).

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch { namespace collada { class CColladaFactory; } }

namespace Structs {
struct GameObjectBasic {
    unsigned char unknown0[0x40];
};
struct Molotov : GameObjectBasic {
    int value64;    // +64
    int value68;    // +68
    int value72;    // +72
    int value76;    // +76
    int value80;    // +80
    int value84;    // +84
    int value88;    // +88
};
}

class b2Body;

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool dynamic);

private:
    unsigned char unknown0[88];
};

class Explosion {
public:
    static void loadExplosion(int type);
};

class LevelObject {
public:
    LevelObject();
    virtual void keyFunction();
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

protected:
    unsigned char unknown4[0x18 - 0x4];
    PhysicAttributes* physics;      // +24
    char* name;                     // +28
    unsigned char unknown32[0x2c - 0x20];
};

class Molotov : public LevelObject {
public:
    Molotov();
    virtual void molotovKeyFunction();
    void Load(const Structs::Molotov& data);

private:
    int value44;              // +44
    int value48;              // +48
    int value52;              // +52
    int value56;              // +56
    int value60;              // +60
    int value64;              // +64
    int value68;              // +68
    int value72;              // +72
    int value76;              // +76
    int value80;              // +80
    int value84;              // +84
    int value88;              // +88
    int value92;              // +92
    int value96;              // +96
    bool flag100;             // +100
    bool flag101;             // +101
    bool flag102;             // +102
    float value104;           // +104
    float value108;           // +108
    float value112;           // +112
    float value116;           // +116
    float value120;           // +120
    float value124;           // +124
    float value128;           // +128
    float value132;           // +132
    float value136;           // +136
    float value140;           // +140
    float value144;           // +144
    float value148;           // +148
    float value152;           // +152
    float value156;           // +156
    float value160;           // +160
    float value164;           // +164
    float value168;           // +168
    float value172;           // +172
    float value176;           // +176
    float value180;           // +180
    float value184;           // +184
    float value188;           // +188
    float value192;           // +192
};

Molotov::Molotov()
{
    flag100 = false;
    flag101 = false;
    flag102 = false;
    value44 = 0;
    value48 = 0;
    value52 = 0;
    value80 = 0;
    value84 = 0;
    value88 = 0;
    value92 = 0;
    value96 = 0;
    value128 = 0;
    value132 = 0;
    value136 = 0;
    value140 = 0;
    value144 = 0;
    value148 = 0;
    value152 = 0;
    value156 = 0;
    value160 = 0;
    value164 = 0;
    value168 = 0;
    value172 = 0;
    value176 = 0;
    value180 = 0;
    value104 = 0;
    value108 = 0;
    value112 = 0;
    value116 = 0;
    value120 = 0;
    value124 = 0;
    value184 = 0;
    value188 = 0;
    value192 = 300.0f;
    Explosion::loadExplosion(0);
}

void Molotov::Load(const Structs::Molotov& data)
{
    LevelObject::Load(data, 0);
    delete[] name;
    name = 0;
    value56 = data.value72;
    value60 = data.value76;
    value64 = data.value88;
    value68 = data.value80;
    value72 = data.value64;
    value76 = data.value84;
    value96 = data.value68;
    physics = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Molotov.cpp", 89, 1)
        PhysicAttributes(1, 0, true);
}
