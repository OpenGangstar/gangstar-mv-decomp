// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}

    T X, Y, Z;
};
}
namespace scene {
class ITimelineController;

struct ISceneNodeAnimatorDispatch {
    void* unknown0[17];
    ITimelineController* (*getTimelineController)(void*); // +68
};
struct ISceneNodeAnimator {
    const ISceneNodeAnimatorDispatch* dispatch;
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* value;
};
struct AnimatorList {
    AnimatorListNode* first;
};

class ISceneNode {
public:
    const AnimatorList& getAnimators() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
}

void particlesFXCallback(glitch::scene::ITimelineController* controller, void* userData);

class Character;
class Vehicle;

struct BoundingDispatch {
    void* unknown0[13];
    const void* (*getBoundingBox)(void*); // +52
};
struct BoundingSource {
    const BoundingDispatch* dispatch;
};

struct VehicleDispatch {
    void* unknown0[35];
    float (*getSpeed)(Vehicle*); // +140
    void* unknown144[32];
    void (*turn)(Vehicle*, bool, float); // +272
};
class Vehicle {
public:
    const VehicleDispatch* dispatch;
    unsigned char unknown4[0x1c - 0x4];
    int unknown28;            // +28
    unsigned char unknown32[0x114 - 0x20];
    Character* tagger;        // +276
};

struct PropHolderDispatch {
    void* unknown0[23];
    void (*detach)(void*, glitch::scene::ISceneNode*); // +92
};
struct PropHolder {
    const PropHolderDispatch* dispatch;
};
struct AttachedProp {
    PropHolder* holder;   // +0
    int unknown4;
    const char* nodeUID;  // +8
};

class Weapon {
public:
    void stopShootSound();
};

struct CharacterDispatch {
    void* unknown0[11];
    void (*attachTo)(Character*, Vehicle*); // +44
    void* unknown48[26];
    BoundingSource* (*getBoundingSource)(Character*); // +152
    void* unknown156[14];
    void (*setState)(Character*, int); // +212
    void* unknown216[3];
    void (*stopFor)(Character*, float); // +228
    void* unknown232[9];
    Vehicle* (*getVehicle)(const Character*); // +268
    void* unknown272[11];
    Weapon* (*getWeapon)(Character*); // +316
    void* unknown320[17];
    void (*setAnimation)(Character*, int animation, float speed, bool, int, int, bool); // +388
};

struct TimerDispatch {
    void* unknown0[4];
    unsigned int (*getTime)(void*); // +16
};
struct MiamiTimer {
    const TimerDispatch* dispatch;
};
struct MiamiDevice {
    unsigned char unknown0[0x20];
    MiamiTimer* timer; // +32
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    MiamiDevice* device; // +0x179bc
};

class CharacterBase {
public:
    virtual void unknown0();
    virtual void unknown4();
    virtual void unknown8();
    virtual void unknown12();
    virtual void unknown16();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown32();
    virtual void unknown36();
    virtual void unknown40();
    virtual void unknown44();
    virtual void unknown48();
    virtual void unknown52();
    virtual void unknown56();
    virtual void unknown60();
    virtual void unknown64();
    virtual void unknown68();
    virtual void unknown72();
    virtual void unknown76();
    virtual void unknown80();
    virtual void unknown84();
    virtual void unknown88();
    virtual void unknown92();
    virtual void unknown96();
    virtual void unknown100();
    virtual void unknown104();
    virtual void unknown108();
    virtual void unknown112();
    virtual void unknown116();
    virtual void unknown120();
    virtual void unknown124();
    virtual void unknown128();
    virtual void unknown132();
    virtual void unknown136();
    virtual void unknown140();
    virtual void unknown144();
    virtual void unknown148();
    virtual void unknown152();
    virtual void unknown156();
    virtual void unknown160();
    virtual void unknown164();
    virtual void unknown168();
    virtual void unknown172();
    virtual void unknown176();
    virtual void unknown180();
    virtual void unknown184();
    virtual void unknown188();
    virtual void unknown192();
    virtual void unknown196();
    virtual void unknown200();
    virtual void unknown204();
    virtual void unknown208();
    virtual void unknown212();
    virtual void unknown216();
    virtual void unknown220();
    virtual void unknown224();
    virtual void unknown228();
    virtual void unknown232();
    virtual void unknown236();
    virtual void unknown240();
    virtual void unknown244();
    virtual void unknown248();
    virtual void unknown252();
    virtual void unknown256();
    virtual void unknown260();
    virtual void unknown264();
    virtual void unknown268();
    virtual void unknown272();
    virtual void unknown276();
    virtual void unknown280();
    virtual void unknown284();
    virtual void unknown288();
    virtual void unknown292();
    virtual void unknown296();
    virtual void unknown300();
    virtual void unknown304();
    virtual void unknown308();
    virtual void unknown312();
    virtual void unknown316();
    virtual void unknown320();
    virtual void unknown324();
    virtual void unknown328();
    virtual void unknown332();
    virtual void unknown336();
    virtual void unknown340();
    virtual void unknown344();
    virtual void unknown348();
    virtual void unknown352();
    virtual void unknown356();
    virtual void unknown360();
    virtual void unknown364();
    virtual void unknown368();
    virtual void unknown372();
    virtual void unknown376();
    virtual void unknown380();
    virtual void unknown384();
    virtual void setAnimation(int animation, float speed, bool, int, int, bool); // +388
};

class Character : public CharacterBase {
public:
    bool isCovered() const;
    void stopForObject();
    const void* getBoundingBox();
    void setNextAnimation(int animation, int, bool, int);
    static void stopParticlesFX(glitch::scene::ISceneNode* node);
    void initDriving(Vehicle* value);
    void turn(bool left, float amount);
    void removeMainAnimation(int blend);
    void removeSubAnimation(int blend);
    void setTaggedVehicle(Vehicle* value);
    void detachProp();
    glitch::core::vector3d<float> getCoverFacing() const;
    bool hasAttacked(unsigned int within);
    void stopShooting();
    float getSpeed() const;

    bool isInAVehicle() const;

private:
    static unsigned int currentTime()
    {
        MiamiTimer* timer = Application::GetInstance()->device->timer;
        return timer->dispatch->getTime(timer);
    }

    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode;         // +16
    unsigned char unknown20[0x3f4 - 0x14];
    glitch::core::vector3d<float> coverNormal;    // +1012
    unsigned char unknown1024[0x444 - 0x400];
    bool shootingStopped;                         // +1092
    unsigned char unknown1093[0x44c - 0x445];
    float filteredSpeed;                          // +1100
    unsigned char unknown1104[0x470 - 0x450];
    float turnAmount;                             // +1136
    bool turnLeft;                                // +1140
    unsigned char unknown1141[0x484 - 0x475];
    int coverState;                               // +1156
    unsigned char unknown1160[0x4e0 - 0x488];
    Vehicle* lastVehicle;                         // +1248
    Vehicle* taggedVehicle;                       // +1252
    unsigned char unknown1256[0x558 - 0x4e8];
    Vehicle* vehicle;                             // +1368
    unsigned char unknown1372[0x584 - 0x55c];
    unsigned int movementFlags;                   // +1412
    unsigned char unknown1416[0x5d0 - 0x588];
    AttachedProp* prop;                           // +1488
    unsigned char unknown1492[0x688 - 0x5d4];
    unsigned int lastAttackTime;                  // +1672
    unsigned char unknown1676[0x6e0 - 0x68c];
    int nextAnimation;                            // +1760
};

void Character::removeMainAnimation(int blend)
{
    const int animation = -1;
    setAnimation(animation, 1.0f, false, 6, blend, false);
}

void Character::removeSubAnimation(int blend)
{
    const int animation = -2;
    setAnimation(animation, 1.0f, false, 6, blend, false);
}
