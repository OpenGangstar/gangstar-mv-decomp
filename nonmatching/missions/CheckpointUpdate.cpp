// Nonmatching research: five completed hypotheses; candidate3 preserves the full196-byte near result.
// Game MIT notice: ../../src/game/rendering/WCH-LICENSE.txt; original compiled source follows unchanged.
// WCH Checkpoint.cpp algorithm lead at 69988911f45f44aa0abe5305ed57be7161e1d984.
// MIT notice in ../rendering/WCH-LICENSE.txt. Miami offsets and dispatch are independently observed.
// Declaration-only ABI slices: unused virtual signatures remain provisional, no class instantiation.
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d&);
};
template<class T> class vector2d;
class quaternion;
} namespace video { struct SMaterial; class IVideoDriver; }
namespace scene { class ISceneNodeAnimator; } }
namespace glitch {
namespace memory { enum E_MEMORY_HINT { MemoryHint0 = 0 }; }
namespace core {
    template<class T> class CMatrix4;
    template<class T> class aabbox3d;
    template<class T, memory::E_MEMORY_HINT H> class SAllocator;
}
namespace io { class IAttributes; struct SAttributeReadWriteOptions; }
}
namespace std {
    template<class T> struct char_traits;
    template<class C, class T, class A> class basic_string;
}
namespace glitch { namespace scene {
// Actual named primary-table slots through getPosition at byte160. Uncalled return
// declarations follow the WCH semantic lead; no whole engine-header ABI claim.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const std::basic_string<char, std::char_traits<char>,
                         core::SAllocator<char, memory::MemoryHint0> >&);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual video::SMaterial& getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::vector3d<float>& getPosition() const;

};
} }

class LevelObject {
public:
    // Actual named primary prefix through hide at byte212. No metadata is defined.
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
    virtual float getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float>&);
    virtual void SetRotation(const glitch::core::vector3d<float>&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual const glitch::core::vector2d<float>& getLinearVelocity() const;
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
    virtual bool setAnimation(int, int, bool, int, bool);
    virtual bool setAnimation(int, float, bool, int, int);
    virtual bool setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);
    virtual void show();
    virtual void hide();
protected:
    unsigned short flags;
};

class CameraManager {
public:
    glitch::scene::ISceneNode* camera;
    static CameraManager* getInstance();
};

class Checkpoint : public LevelObject {
public:
    // Real undefined grab override owns this isolated view's key function.
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void Update(int elapsed);
};

typedef char CheckpointUpdateVectorExtent[sizeof(glitch::core::vector3d<float>) == 12 ? 1 : -1];

void Checkpoint::Update(int elapsed)
{
    const glitch::core::vector3d<float> unusedPosition = GetPosition();
    const glitch::core::vector3d<float> position = GetPosition();
    const glitch::core::vector3d<float>& cameraPosition = CameraManager::getInstance()->camera->getPosition();
    const float dx = position.X - cameraPosition.X;
    const float dy = position.Y - cameraPosition.Y;
    const float dz = position.Z - cameraPosition.Z;
    const float distanceSquared = dx * dx + dy * dy + dz * dz;
    if (!(flags & 2u)) {
        if (distanceSquared <= 100000000.0f)
            show();
    } else if (distanceSquared > 100000000.0f) {
        hide();
    }
    LevelObject::Update(elapsed);
}
