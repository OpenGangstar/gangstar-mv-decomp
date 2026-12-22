// Vehicle destructors (D2, D1 and the deleting D0).
// LevelObject declarations adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; see src/game/world/WCH-LICENSE.txt.
// Virtual slot order follows the retail _ZTV7Vehicle vtable (424 bytes, secondary
// marker base at +44). UpdateCarSounds is declared before the destructor so the
// vtable is not emitted here (it is referenced through the GOT). The destructor body
// follows the WCH Vehicle::~Vehicle shape with Miami offsets from retail D2 (0x34d221).

namespace glitch {
namespace core {
template<class T> class vector3d;
template<class T> class CMatrix4;
class quaternion;
}
namespace video { class IVideoDriver; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {

class ISceneNode {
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
void dropAllInOne(glitch::scene::ISceneNode* node);

class PhysicAttributes;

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

    void showHighlight(int);
    static unsigned char s_nodePoolID[256];

    // Only the fields the Vehicle destructor reads are named.
    unsigned char unobserved4[20];
    PhysicAttributes* physics;          // +24
    unsigned char unobserved28[8];
    unsigned char nodePoolIndex;        // +36
    unsigned char unobserved37[7];

};

namespace Structs { struct Vehicle; struct Boat; struct Helicopter; struct Moto; }
class Character;
class Box2DUserInfo;
class b2Body;

// Secondary base at +44 holding only getMarkerType (Player has the same base as its
// primary). Its real name is not recovered.
class MarkerInterface {
public:
    virtual int getMarkerType() = 0;
};

// Vehicle's own virtual slots in retail _ZTV7Vehicle order (216..408); parameter
// lists simplified.
class b2Body {
public:
    unsigned char unobserved0[144];
    void* userData;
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

class PhysicAttributes {
public:
    ~PhysicAttributes();
    static b2World* s_world;
};

class CarSounds {
public:
    ~CarSounds();
};

class CarSoundParameters {
public:
    ~CarSoundParameters();
};

class CollisionMesh {
public:
    ~CollisionMesh();

private:
    unsigned char unobserved0[4];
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

    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

namespace std {
template <class T>
class allocator {
public:
    void deallocate(T* pointer, unsigned int count);
};

template <class T>
class vector {
public:
    ~vector()
    {
        if (start)
            storage.deallocate(start, storage.data - start);
    }

    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    struct Proxy : public allocator<T> {
        T* data;
    };

    T* start;
    T* finish;
    Proxy storage;
};
}  // namespace std

namespace glitch {
// Non-polymorphic here: the retail virtual-base adjustment reads the vbase offset
// at vptr-12 (no vcall offset precedes it).
class IReferenceCounted {
public:
    bool drop() const;

private:
    int referenceCount;
};

namespace scene {
class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void animateNode(ISceneNode* node, unsigned int timeMs) = 0;
};
}  // namespace scene

inline void intrusive_ptr_release(IReferenceCounted* object)
{
    object->drop();
}
}  // namespace glitch

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            glitch::intrusive_ptr_release(px);
    }

private:
    T* px;
};
}  // namespace boost

class Vehicle : public LevelObject, public MarkerInterface {
public:
    virtual void UpdateCarSounds();
    virtual ~Vehicle();
    virtual int getSmallImpactSound();
    virtual int getMediumImpactSound();
    virtual int getHardImpactSound();
    virtual void menuCleanup();
    virtual void Load(const Structs::Vehicle&);
    virtual void loadExtraNodeElements();
    virtual int getClosestEntryPoint(const Character&);
    virtual void startDriving();
    virtual void stopDriving();
    virtual void playDriveSfx(unsigned int);
    virtual int getLeftEnterAnimation() const;
    virtual int getRightEnterAnimation() const;
    virtual int getLeftExitAnimation() const;
    virtual int getRightExitAnimation() const;
    virtual void spinWheels(float);
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual void step();
    virtual void stepPhysic();
    virtual void CreateWheels(Box2DUserInfo*);
    virtual void DestroyWheels();
    virtual void ResetBodyPosition();
    virtual bool isDoorClear(bool, b2Body*);
    virtual void cleanTargets();
    virtual bool hasDoors() const;
    virtual bool hasWheels() const;
    virtual bool shouldOverrideCharacterTurn() const;
    virtual bool shouldOverrideCharacterLean() const;
    virtual float getTurnIntensity() const;
    virtual bool turningRight() const;
    virtual void _processAccel(int);
    virtual void _processBrake(int);
    virtual void _processReverse(int);
    virtual void _applyStopCondition();
    virtual void _handleDestruction(int);
    virtual void _setFire(int);
    virtual void loadExplosion();
    virtual void UpdatePhysic(float);
    virtual void UpdateCarTireTrails(int, int);
    virtual void* getTrails() const;
    virtual void* getTireSmoke() const;
    virtual int getMarkerType();
    virtual bool isDoorOpened(bool) const;
    virtual bool isDoorOpening(bool) const;
    virtual void collision(Vector3, int, Vehicle*);
    virtual int getImpactSound(float, int, Vehicle*);
    virtual void respondToCollision(const Vector3&, float);
    virtual float getMaxSpeed() const;

    void _cleanupSounds(bool);
    void stopSiren();

private:
    unsigned char unobserved48[84];
    int count132;                                   // +132
    unsigned char* data136;                         // +136
    unsigned char unobserved140[244];
    unsigned int flags384;                          // +384
    unsigned char unobserved388[56];
    // Reference-counted members whose glitch types are not recovered.
    boost::intrusive_ptr<glitch::IReferenceCounted> object444;  // +444
    boost::intrusive_ptr<glitch::IReferenceCounted> object448;  // +448
    unsigned char unobserved452[12];
    CarSounds* carSounds;                           // +464
    CarSoundParameters* carSoundParameters;         // +468
    unsigned char unobserved472[120];
    b2Body* collisionBody;                          // +592
    unsigned char unobserved596[28];
    glitch::scene::ISceneNode* enabledSceneNode;    // +624
    unsigned char unobserved628[32];
    unsigned char* enterAnim;                       // +660
    unsigned char* exitAnim;                        // +664
    unsigned char unobserved668[156];
    CustomVector<int> customVector824;              // +824
    unsigned char unobserved836[4];
    CollisionMesh collisionMesh;                    // +840
    unsigned char unobserved844[120];
    glitch::scene::ISceneNodeAnimator* explosionAnimator;   // +964
    unsigned char unobserved968[72];
    std::vector<Character*> passengers;             // +1040
};

class Player : public MarkerInterface {
public:
    virtual ~Player();
    virtual void Load();
    virtual void enable();
    virtual bool isInSnipingHUD();
    virtual void leaveCombat();
    virtual void Update(int);
    virtual void Stop();
    virtual void setVehicle(Vehicle*);
    virtual void move(float, float);
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual void show(bool);
    virtual void hide();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void startDriving();
    virtual Vehicle* getVehicle() const;

    void stopDriving(bool);
    void setLastUsedVehicle(Vehicle*);
    void initMoveTo(const Vehicle*);

    Vehicle* getMoveTarget() const { return moveTarget; }

    static Player* s_player;

    unsigned char unobserved4[1792];
    int drivingState;                   // +0x704
    unsigned char unobserved708[8];
    Vehicle* moveTarget;                // +0x710
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject*, bool, bool);
};

class IEvent {
public:
    explicit IEvent(int id) : eventID(id) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

class EvVehicleDestroyed : public IEvent {
public:
    explicit EvVehicleDestroyed(Vehicle* destroyed) : IEvent(21), vehicle(destroyed) {}

private:
    Vehicle* vehicle;
};

class EventManager {
public:
    void raise(const IEvent& event);
    static EventManager* s_eventManager;
};

class SceneRootNode {
public:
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
    virtual bool removeChild(glitch::scene::ISceneNode* child);
};

struct SceneManager {
    int unobserved0;
    SceneRootNode* root;                // +4
};

struct Device {
    unsigned char unobserved0[28];
    SceneManager* sceneManager;         // +28
};

class Application {
public:
    static Application* GetInstance();
    Device* GetDevice() { return device; }

private:
    unsigned char unobserved0[0x179bc];
    Device* device;                     // +0x179bc
};

void operator delete(void*) throw();
void operator delete[](void*) throw();

Vehicle::~Vehicle()
{
    _cleanupSounds(true);
    stopSiren();
    Player* player = Player::s_player;
    if (flags384 & (1u << 16)) {
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
    }
    if (Player::s_player) {
        if (Player::s_player->getVehicle() == this) {
            player->stopDriving(true);
            player->setVehicle(0);
            player->drivingState = 0;
            player->setLastUsedVehicle(0);
        }
        if (Player::s_player->getMoveTarget() == this) {
            player->initMoveTo(0);
            player->Stop();
        }
    }
    if (collisionBody) {
        DestroyWheels();
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(collisionBody->userData);
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            collisionBody->userData = 0;
        }
        PhysicAttributes::s_world->DestroyBody(collisionBody);
        collisionBody = 0;
    }
    delete physics;
    physics = 0;
    {
        EventManager* events = EventManager::s_eventManager;
        EvVehicleDestroyed event(this);
        events->raise(event);
    }
    delete carSounds;
    delete carSoundParameters;
    delete[] enterAnim;
    enterAnim = 0;
    delete[] exitAnim;
    exitAnim = 0;
    if (explosionAnimator)
        explosionAnimator->drop();
    if (s_nodePoolID[nodePoolIndex] == 0xff && enabledSceneNode) {
        Application::GetInstance()->GetDevice()->sceneManager->root->removeChild(enabledSceneNode);
        enabledSceneNode = 0;
    }
    if (count132 > 0) {
        delete[] data136;
        data136 = 0;
    }
    customVector824.clear();
    passengers.clear();
}
