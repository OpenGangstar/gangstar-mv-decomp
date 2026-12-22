// Helicopter destructors (D1, D2 and the deleting D0).
// LevelObject declarations adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984; see src/game/world/WCH-LICENSE.txt.
// Virtual slot order follows the retail _ZTV10Helicopter vtable (428 bytes: 102 primary
// slots and the secondary marker base at +44). loadExtraNodeElements is declared first
// so the vtable is not emitted here (it is referenced through the GOT).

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

    // Fields through +44 are not modeled; the marker base follows at +44.
    unsigned char levelObjectData[40];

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
class Vehicle : public LevelObject, public MarkerInterface {
public:
    virtual ~Vehicle();
    virtual void UpdateCarSounds();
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
};

class Helicopter : public Vehicle {
public:
    virtual void loadExtraNodeElements();
    virtual ~Helicopter();
    virtual void Load(const Structs::Helicopter&);
};

void operator delete(void*) throw();

Helicopter::~Helicopter()
{
}
