// BulletTraceManager.cpp: one source for the retail translation unit
// BulletTraceManager.cpp (STT_FILE #11620), verified in got-tools-v3.7 per-TU mode
// (miami_tu_v1). It merges the former units BulletTraceManagerImpacts.cpp,
// BulletTraceRegister.cpp, BulletTraceManagerBoundingBox.cpp and
// BulletTraceManagerDestructors.cpp on one class view. Functions appear in retail
// address order.
//
// Reconstructed from Miami retail assembly; getImpacts adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/combat/BulletTraceManager.cpp:31
// (see src/game/world/WCH-LICENSE.txt).
//
// Hierarchy recovered from the Miami VTT/construction vtables:
// _ZTT18BulletTraceManager (8 entries), _ZTC18BulletTraceManager0_N6glitch5scene10ISceneNodeE,
// _ZTC18BulletTraceManager0_N6glitch2io26IAttributeExchangingObjectE (vbase IReferenceCounted
// at +0x300). Partial private declarations only.
//
// onAnimate is declared first in BulletTraceManager, so it is the key function; it is
// not matched yet and stays undefined, so the vtable, VTT and construction vtables are
// not emitted here (PlayBulletTrace, onAnimate, render and the constructors are still
// open). The TU also carries glitch::ps::vHalf from the particle headers, whose static
// initializer precedes the getBoundingBox guard in the TU's .bss.

namespace glitch {

namespace core {
template <typename T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};

template <typename T>
class aabbox3d {
public:
    aabbox3d(T minX, T minY, T minZ, T maxX, T maxY, T maxZ)
        : MinEdge(minX, minY, minZ), MaxEdge(maxX, maxY, maxZ) {}

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}  // namespace core

class IReferenceCounted {
public:
    // Retail slot order: D1, D0, onDelete. onDelete is the first non-inline virtual,
    // so IReferenceCounted's vtable is not emitted here.
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    bool drop() const;

private:
    int referenceCounter;
    const char* debugName;
};

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes*, SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(IAttributes*, SAttributeReadWriteOptions*);
    virtual ~IAttributeExchangingObject() {}
};
}  // namespace io

namespace video {
class CMaterial;

class CVertexStreams {
public:
    ~CVertexStreams();
    int referenceCounter;
};

inline void intrusive_ptr_release(CVertexStreams* streams)
{
    if (__builtin_expect(--streams->referenceCounter == 0, 0))
        delete streams;
}
}  // namespace video

inline void intrusive_ptr_release(IReferenceCounted* object)
{
    object->drop();
}

namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;
struct SceneNodeString;
struct Matrix4;
struct Quaternion;
struct Vector3;
typedef core::aabbox3d<float> BoundingBox;

enum E_CULLING_TYPE { EAC_OFF = 0, EAC_FORCE_32BIT = 0x7fffffff };

class ISceneManager {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void registerNodeForRendering(void* node, void* data, int pass, int type,
                                          int layer, int order);  // +36
};

// Virtual slots in the order of the retail _ZTV18BulletTraceManager primary vtable
// (parameter lists simplified where the destructors do not depend on them).
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode();
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void*);
    virtual int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const SceneNodeString&);
    virtual const BoundingBox& getBoundingBox() const = 0;
    virtual const BoundingBox getTransformedBoundingBox() const;
    virtual const Matrix4& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(Matrix4&);
    virtual Matrix4 getRelativeTransformation() const;
    virtual void setRelativeTransformation(const Matrix4&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual int getUID() const;
    virtual int getScopeID() const;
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
    virtual void* getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const Vector3& getScale() const;
    virtual void setScale(const Vector3&);
    virtual const Quaternion& getRotation() const;
    virtual void setRotation(const Quaternion&);
    virtual const Vector3& getPosition() const;
    virtual void setPosition(const Vector3&);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector*);
    virtual void updateAbsolutePosition(bool);
    virtual int getType() const;
    virtual ISceneNode* clone();
    virtual void setGameData(void*);
    virtual void* getGameData() const;
    virtual void setCameraOffset(float);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int);
    virtual int getRenderingLayer() const;
    virtual void onMaterialChanged();
    virtual void resetTransform(bool);
    virtual void setNodeHierarchyAsShadowCaster(bool);
    virtual void onDelete();
    virtual void notifyVisibilityChanged(bool);
    virtual void onChangedSceneManager();

    void setAutomaticCulling(E_CULLING_TYPE state);

protected:
    unsigned char unknown004[0x110 - 4];
    ISceneManager* sceneManager;            // +0x110
    unsigned char unknown114[0x118 - 0x114];
    E_CULLING_TYPE automaticCulling;        // +0x118
};
}  // namespace scene

}  // namespace glitch

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }

private:
    T* px;
};

// Instantiated (weak) elsewhere in the retail image.
template <>
intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}  // namespace boost

class BulletTraceManager : public glitch::scene::ISceneNode {
public:
    virtual void onAnimate(unsigned int);
    virtual bool onRegisterSceneNode();
    virtual ~BulletTraceManager();
    virtual void render(void*);
    virtual const glitch::scene::BoundingBox& getBoundingBox() const;

    glitch::scene::ISceneNode** getImpacts();

private:
    unsigned char unknown11c[0x2ec - 0x11c];
    int traceCount;                                                  // +0x2ec
    boost::intrusive_ptr<glitch::video::CMaterial> material;         // +0x2f0
    boost::intrusive_ptr<glitch::video::CVertexStreams> vertexStreams;
    boost::intrusive_ptr<glitch::IReferenceCounted> sharedResource;
    glitch::scene::ISceneNode** impacts;                             // +0x2fc
};

typedef char BulletTraceManagerExtent[sizeof(BulletTraceManager) == 768 + 12 ? 1 : -1];

glitch::scene::ISceneNode** BulletTraceManager::getImpacts()
{
    return impacts;
}

// Registers the trace material (+0x2f0; trace count +0x2ec) with the scene manager
// (+0x110) while automatic culling (+0x118) is temporarily disabled.
bool BulletTraceManager::onRegisterSceneNode()
{
    if (traceCount > 0) {
        glitch::scene::E_CULLING_TYPE culling = automaticCulling;
        setAutomaticCulling(glitch::scene::EAC_OFF);
        sceneManager->registerNodeForRendering(this, &material, 0, 8, 0, 0x7fffffff);
        setAutomaticCulling(culling);
    }
    return true;
}

// Function-local empty box.
const glitch::scene::BoundingBox& BulletTraceManager::getBoundingBox() const
{
    static glitch::core::aabbox3d<float> EmptyBox(0, 0, 0, 0, 0, 0);
    return EmptyBox;
}

BulletTraceManager::~BulletTraceManager()
{
    for (int i = 0; i < 8; ++i)
        impacts[i]->drop();
    delete[] impacts;
    impacts = 0;
}
