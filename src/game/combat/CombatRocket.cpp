// Rocket constructor and Rocket::Load.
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
struct Rocket : GameObjectBasic {
    int value64;    // +64
    float value68;  // +68
    int value72;    // +72
    int value76;    // +76
    int value80;    // +80
    int value84;    // +84
    int value88;    // +88
};
struct Grenade : Rocket {
};
struct Molotov : Rocket {
};
}

class Character {
public:
    void onRocketLaunched();
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* pointer);
};

class b2Body {
public:
    void* GetUserData() { return m_userData; }
    void SetUserData(void* data) { m_userData = data; }

private:
    unsigned char unknown0[0x90];
    void* m_userData;               // +144
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    PhysicAttributes(int type, b2Body* body, bool dynamic);
    ~PhysicAttributes();
    static b2World* s_world;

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
    virtual ~LevelObject();
    void Load(const Structs::GameObjectBasic& data, glitch::collada::CColladaFactory* factory);

protected:
    unsigned char unknown4[0x18 - 0x4];
    PhysicAttributes* physics;      // +24
    char* name;                     // +28
    unsigned char unknown32[0x2c - 0x20];
};

class Rocket : public LevelObject {
public:
    Rocket();
    virtual void rocketKeyFunction();
    virtual ~Rocket();
    void Load(const Structs::Rocket& data);

private:
    b2Body* body;                   // +44
    int value48;                    // +48
    Character* owner;               // +52
    int value56;                    // +56
    int value60;                    // +60
    int value64;                    // +64
    int value68;                    // +68
    int value72;                    // +72
    int value76;                    // +76
    int timer;                      // +80
    int value84;                    // +84
    bool exploded;                  // +88
    bool launched;                  // +89
    float value92;                  // +92
    float value96;                  // +96
    float value100;                 // +100
    float value104;                 // +104
    float value108;                 // +108
    float value112;                 // +112
};

Rocket::Rocket()
{
    exploded = false;
    body = 0;
    value48 = 0;
    owner = 0;
    timer = 0;
    value84 = 0;
    launched = false;
    value92 = 0;
    value96 = 0;
    value100 = 0;
    value104 = 0;
    value108 = 0;
    value112 = 0;
    Explosion::loadExplosion(0);
}

Rocket::~Rocket()
{
    if (body) {
        Box2DUserInfo* info = (Box2DUserInfo*)body->GetUserData();
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            body->SetUserData(0);
        }
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
    }
    if (physics) {
        delete physics;
        physics = 0;
    }
    if (launched) {
        owner->onRocketLaunched();
        timer = 0;
        launched = false;
    }
}

void Rocket::Load(const Structs::Rocket& data)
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
    physics = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Weapon\\Rocket.cpp", 72, 1)
        PhysicAttributes(1, 0, true);
}
