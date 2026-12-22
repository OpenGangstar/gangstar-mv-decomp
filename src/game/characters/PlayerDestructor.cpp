// Player destructor (D2 and D1), Miami reconstruction from retail assembly (D2 0x32b6d4).
// LevelObject and ISceneNode declarations follow infra-got VehicleDestructors.cpp, which
// adapts gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984; see
// src/game/world/WCH-LICENSE.txt.
// Vtable groups follow retail _ZTV6Player (612 bytes): the MarkerInterface primary group
// (42 slots), the Character group at +184 (102 slots) and the Character event-listener group at
// +600 (Character+0x3d0). Slots without a recovered name are placeholders. getMarkerType is
// declared first, so it is the key function and the vtable is not emitted here.
// Partial ABI views only.

namespace glitch {
// Non-polymorphic here: the retail virtual-base adjustment reads the vbase offset
// at vptr-12 (no vcall offset precedes it).
class IReferenceCounted {
public:
    bool drop() const;

private:
    int referenceCount;
};

namespace core {
template<class T> class vector3d;
template<class T> class CMatrix4;
class quaternion;
}
namespace video { class IVideoDriver; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
};

}
}

typedef glitch::core::vector3d<float> Vector3;

class PhysicAttributes {
public:
    ~PhysicAttributes();
    static class b2World* s_world;
};

class b2Body {
public:
    unsigned char unobserved0[0x90];
    void* userData;                            // 0x90
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* storage);
};

class WeaponInfos;

class WeaponManager {
public:
    void releaseWeaponInfos(WeaponInfos* infos) const;
    static WeaponManager* s_weaponManager;
};

void CustomFree(void* pointer, int pool);

template <class T>
class CustomVector {
public:
    ~CustomVector()
    {
        if (start)
            CustomFree(start, 0);
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

class IEvent;
class EventManager;

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);

    unsigned char unobserved4[20];
    PhysicAttributes* physics;          // +24
    unsigned char unobserved28[8];
    unsigned char nodePoolIndex;        // +36
    unsigned char unobserved37[7];

};

// Unrecovered non-polymorphic data between LevelObject (44 bytes) and the listener base.
struct CharacterPrefixFields {
    unsigned char unobserved[0x3d0 - 44];
};

class EventListener {
public:
    virtual ~EventListener();
    virtual void onEvent(const IEvent* event, const EventManager* manager);
};

class Character : public LevelObject, public CharacterPrefixFields, public EventListener {
public:
    virtual ~Character();
    virtual void clean();
    virtual void characterSlot52();
    virtual void characterSlot53();
    virtual void characterSlot54();
    virtual void characterSlot55();
    virtual void characterSlot56();
    virtual void characterSlot57();
    virtual void characterSlot58();
    virtual void characterSlot59();
    virtual void characterSlot60();
    virtual void characterSlot61();
    virtual void characterSlot62();
    virtual void characterSlot63();
    virtual void characterSlot64();
    virtual void characterSlot65();
    virtual void characterSlot66();
    virtual void characterSlot67();
    virtual void characterSlot68();
    virtual void characterSlot69();
    virtual void characterSlot70();
    virtual void characterSlot71();
    virtual void characterSlot72();
    virtual void characterSlot73();
    virtual void characterSlot74();
    virtual void characterSlot75();
    virtual void characterSlot76();
    virtual void characterSlot77();
    virtual void characterSlot78();
    virtual void characterSlot79();
    virtual void characterSlot80();
    virtual void characterSlot81();
    virtual void characterSlot82();
    virtual void characterSlot83();
    virtual void characterSlot84();
    virtual void characterSlot85();
    virtual void characterSlot86();
    virtual void characterSlot87();
    virtual void characterSlot88();
    virtual void characterSlot89();
    virtual void characterSlot90();
    virtual void characterSlot91();
    virtual void characterSlot92();
    virtual void characterSlot93();
    virtual void characterSlot94();
    virtual void characterSlot95();
    virtual void characterSlot96();
    virtual void characterSlot97();
    virtual void characterSlot98();
    virtual void characterSlot99();
    virtual void characterSlot100();
    virtual void characterSlot101();

    void cleanPhysic();

    unsigned char unobserved3d4[0x550 - 0x3d4];
    b2Body* collisionBody;                     // 0x550
    unsigned char unobserved554[0x588 - 0x554];
};

class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

// The application object exposes a resource owner through an unrecovered pointer chain.
class ResourceOwner {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void release(void* resource);     // slot 24 (+96)
};

struct ResourceHolder {
    unsigned char unobserved0[4];
    ResourceOwner* owner;                      // +4
};

struct ApplicationSubsystem {
    unsigned char unobserved0[28];
    ResourceHolder* holder;                    // +28
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179bc];
    ApplicationSubsystem* subsystem;           // 0x179bc
};

struct PlayerResourceSlot {
    void* resource;
    unsigned char unobserved4[24];
};

class Player : public MarkerInterface, public Character {
public:
    virtual int getMarkerType();
    virtual ~Player();
    virtual void playerSlot3();
    virtual void playerSlot4();
    virtual void playerSlot5();
    virtual void playerSlot6();
    virtual void playerSlot7();
    virtual void playerSlot8();
    virtual void playerSlot9();
    virtual void playerSlot10();
    virtual void playerSlot11();
    virtual void playerSlot12();
    virtual void playerSlot13();
    virtual void playerSlot14();
    virtual void playerSlot15();
    virtual void playerSlot16();
    virtual void playerSlot17();
    virtual void playerSlot18();
    virtual void playerSlot19();
    virtual void playerSlot20();
    virtual void playerSlot21();
    virtual void playerSlot22();
    virtual void playerSlot23();
    virtual void playerSlot24();
    virtual void playerSlot25();
    virtual void playerSlot26();
    virtual void playerSlot27();
    virtual void playerSlot28();
    virtual void playerSlot29();
    virtual void playerSlot30();
    virtual void playerSlot31();
    virtual void playerSlot32();
    virtual void playerSlot33();
    virtual void playerSlot34();
    virtual void playerSlot35();
    virtual void playerSlot36();
    virtual void playerSlot37();
    virtual void playerSlot38();
    virtual void playerSlot39();
    virtual void playerSlot40();
    virtual void playerSlot41();

    unsigned char unobserved58c[0x754 - 0x58c];
    int skippedSlot;                           // 0x754, slot index the loop leaves alone
    glitch::scene::ISceneNode* resourceNodes[2];   // 0x758
    unsigned char unobserved760[8];
    PlayerResourceSlot resourceSlots[2];       // 0x768
    unsigned char unobserved7a0[0x7dc - 0x7a0];
    CustomVector<int> customVector7dc;         // 0x7dc
    unsigned char unobserved7e8[4];
    WeaponInfos* weaponInfos;                  // 0x7ec
};

Player::~Player()
{
    WeaponManager::s_weaponManager->releaseWeaponInfos(weaponInfos);
    weaponInfos = 0;
    cleanPhysic();
    ResourceOwner* owner = Application::GetInstance()->subsystem->holder->owner;
    for (int i = 0; i < 2; ++i) {
        if (i != skippedSlot) {
            if (resourceNodes[i]) {
                resourceNodes[i]->remove();
                resourceNodes[i]->drop();
            }
            if (resourceSlots[i].resource)
                owner->release(resourceSlots[i].resource);
        }
    }
    Character::clean();
    delete physics;
    physics = 0;
    if (collisionBody) {
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(collisionBody->userData);
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
        }
        PhysicAttributes::s_world->DestroyBody(collisionBody);
        collisionBody = 0;
    }
}
