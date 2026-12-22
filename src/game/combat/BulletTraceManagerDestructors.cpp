// BulletTraceManager destructors and their virtual-base thunks.
// Hierarchy recovered from the Miami VTT/construction vtables:
// _ZTT18BulletTraceManager (8 entries), _ZTC18BulletTraceManager0_N6glitch5scene10ISceneNodeE,
// _ZTC18BulletTraceManager0_N6glitch2io26IAttributeExchangingObjectE (vbase IReferenceCounted at +0x300).
// Partial private declarations; only what the destructors touch.

namespace glitch {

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

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;
struct SceneNodeString;
struct Matrix4;
struct Quaternion;
struct Vector3;
struct BoundingBox;

// Virtual slots in the order of the retail _ZTV18BulletTraceManager primary vtable
// (parameter lists simplified where the destructors do not depend on them).
class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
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
    // onRegisterSceneNode is the key function (defined elsewhere), so the vtable,
    // VTT and construction vtables are not emitted here.
    virtual void onRegisterSceneNode();
    virtual ~BulletTraceManager();
    virtual void onAnimate(unsigned int);
    virtual void render(void*);
    virtual const glitch::scene::BoundingBox& getBoundingBox() const;

private:
    unsigned char sceneNodeAndTraceData[748];
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    boost::intrusive_ptr<glitch::video::CVertexStreams> vertexStreams;
    boost::intrusive_ptr<glitch::IReferenceCounted> sharedResource;
    glitch::scene::ISceneNode** impacts;
};

typedef char BulletTraceManagerExtent[sizeof(BulletTraceManager) == 768 + 12 ? 1 : -1];

BulletTraceManager::~BulletTraceManager()
{
    for (int i = 0; i < 8; ++i)
        impacts[i]->drop();
    delete[] impacts;
    impacts = 0;
}
