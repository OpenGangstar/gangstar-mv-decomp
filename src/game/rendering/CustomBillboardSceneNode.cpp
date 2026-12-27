// CustomBillboardSceneNode.cpp: one source for the retail translation unit
// CustomBillboardSceneNode.cpp (STT_FILE #5543, retail path
// sources/Game/GLitchExtensions/CustomBillboardSceneNode.cpp), verified in per-TU
// mode (miami_tu_v1). It merges the former units CustomBillboardSceneNodeSetParent,
// CustomBillboardSceneNodeConstructor, CustomBillboardSceneNodeDebug and
// CustomBillboardSceneNodeAnimate on one class view. Functions appear in retail
// address order.
//
// glitch::ps::vHalf is the particle headers' file-local vector;
// no function of this file uses it.
//
// Adapted from WCH CustomBillboardSceneNode.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, matrix4, quaternion and color interfaces.
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgement in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be clearly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
//
// Class view: the glitch chain is ISceneNode (IAttributeExchangingObject as a nearly
// empty virtual primary base, IReferenceCounted at +0x1d0 virtually), then
// CEmptySceneNode, collada::CSceneNode, collada::CRootSceneNode, then this class.
// Retail VTT sizes (5, 8, 11, 14 and 17 entries) and 300-byte vtables at every level
// fix the shape. Every level declares the virtuals that its retail construction vtable
// overrides, in slot order. Offsets are those of the retail loads and stores; gaps
// are unobserved.

extern "C" void* memset(void* destination, int value, unsigned int size);
extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

namespace std {
template<class C> struct char_traits;
template<class C, class T, class A> class basic_string;
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}

namespace core {
template<class T, memory::E_MEMORY_HINT Hint> class SAllocator;

template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    vector3d crossProduct(const vector3d& other) const
    {
        return vector3d(-other.Y * Z + other.Z * Y,
                        -other.Z * X + Z * other.X,
                        Y * -other.X + other.Y * X);
    }

    vector3d& normalize();
};

typedef vector3d<float> SceneVector;

template<class T> class CMatrix4 {
public:
    enum Constructor { DoNotInitializeElements };

    explicit CMatrix4(Constructor) : definitelyIdentityMatrix(false) {}

    CMatrix4(const CMatrix4& source) : definitelyIdentityMatrix(false)
    {
        memcpy(this, &source, sizeof(elements) + sizeof(definitelyIdentityMatrix));
    }

    T& mutableElement(unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return elements[index];
    }

    void setAxes(const vector3d<T>& right, const vector3d<T>& forward, const vector3d<T>& up)
    {
        memset(elements, 0, sizeof(elements));
        elements[15] = T(1);
        definitelyIdentityMatrix = false;
        elements[0] = right.X;
        elements[1] = right.Y;
        elements[2] = right.Z;
        elements[4] = forward.X;
        elements[5] = forward.Y;
        elements[6] = forward.Z;
        elements[8] = up.X;
        elements[9] = up.Y;
        elements[10] = up.Z;
    }

private:
    T elements[16];
    bool definitelyIdentityMatrix;
};

class quaternion {
public:
    explicit quaternion(const CMatrix4<float>& matrix) { *this = matrix; }
    quaternion& operator=(const CMatrix4<float>& matrix);

private:
    float X, Y, Z, W;
};

typedef std::basic_string<char, std::char_traits<char>, SAllocator<char, memory::EMH_DEFAULT> > SceneName;
template<class T> class aabbox3d;
}

namespace video {
class IVideoDriver;
class SColor {
public:
    SColor(unsigned int alpha, unsigned int red, unsigned int green, unsigned int blue)
        : b(blue), g(green), r(red), a(alpha) {}

    unsigned char b, g, r, a;
};
}

struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

// Retail's IReferenceCounted members are header inlines (weak copies attributed to
// Application.cpp). onDelete is declared out of line here only so that this file
// does not emit those copies: per-TU units may not carry the operator delete binding
// that only IReferenceCounted's D0 would use.
class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

struct SEvent;

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out, SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(IAttributes* in, SAttributeReadWriteOptions* options);
    virtual ~IAttributeExchangingObject();
};

// Inline in the engine header. Its retail copies are attributed to
// CCustomBatchGridSceneNode.cpp, so this file only inlines it and emits no copy.
extern inline __attribute__((gnu_inline)) IAttributeExchangingObject::~IAttributeExchangingObject()
{
}
}

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;

class ISceneNode : public virtual io::IAttributeExchangingObject {
public:
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode();
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void* driver) = 0;
    virtual unsigned int getRenderVertexCount(void* driver) const;
    virtual const char* getName() const;
    virtual void setName(const char* name);
    virtual void setName(const core::SceneName& name);
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>& transform);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>& transform);
    virtual void setVisible(bool visible);                 // +0x48
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(ISceneNode* child);
    virtual bool removeChild(ISceneNode* child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(ISceneNodeAnimator* animator);
    virtual void removeAnimator(ISceneNodeAnimator* animator);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator* animator);
    virtual void removeBindedAnimator(ISceneNodeAnimator* animator);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::SceneVector& getScale() const;
    virtual void setScale(const core::SceneVector& scale);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion& rotation);
    virtual const core::SceneVector& getPosition() const;
    virtual void setPosition(const core::SceneVector& position);
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual ITriangleSelector* getTriangleSelector() const;
    virtual void setTriangleSelector(ITriangleSelector* selector);
    virtual void updateAbsolutePosition(bool recursive);
    virtual int getType() const;
    virtual ISceneNode* clone();
    virtual void setGameData(void* data);
    virtual void* getGameData() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void onMaterialChanged();
    virtual void resetTransform(bool recursive);
    virtual void setNodeHierarchyAsShadowCaster(bool caster);
    virtual void onDelete();
    virtual void notifyVisibilityChanged(bool visible);
    virtual void onChangedSceneManager();

    core::SceneVector getAbsolutePosition() const;

    unsigned char unknown004[0x11c - 4];
    unsigned int visibility;                               // +0x11c
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void setProjectionMatrix(const core::CMatrix4<float>& projection, bool orthogonal);
    virtual const core::CMatrix4<float>& getProjectionMatrix() const;
    virtual const core::CMatrix4<float>& getViewMatrix() const;
    virtual bool onEvent(const SEvent& event);
    virtual void setTarget(const core::SceneVector& target);
    virtual const core::SceneVector& getTarget() const;
};

class CEmptySceneNode : public ISceneNode {
public:
    virtual ~CEmptySceneNode();
    virtual void render(void* driver);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual int getType() const;
    virtual ISceneNode* clone();
};
}

namespace collada {
class CColladaDatabase;
struct SNode;

class CSceneNode : public scene::CEmptySceneNode {
public:
    virtual ~CSceneNode();
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void* getUserProperty() const;
    virtual const char* getUserPropertyStr() const;
    virtual int getType() const;
    virtual void resetTransform(bool recursive);

    unsigned char unknown120[0x150 - 0x120];
    SNode* node;                                           // +0x150
    unsigned char unknown154[0x1b8 - 0x154];
    scene::ISceneNode* billboardParent;                    // +0x1b8
};

class CRootSceneNode : public CSceneNode {
public:
    CRootSceneNode(const CColladaDatabase& database);
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options);
    virtual ~CRootSceneNode();
    virtual bool onRegisterSceneNode();
    virtual void onAnimate(unsigned int time);
    virtual const char* getUID() const;
    virtual void* getMaterial(unsigned int index) const;
    virtual unsigned int getMaterialCount() const;
    virtual int getType() const;
};
}
}

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

class GS3DStuff {
public:
    static void draw3DLineBuffered(const glitch::core::vector3d<float>& origin,
                                   const glitch::core::vector3d<float>& endpoint,
                                   glitch::video::SColor color);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNode* getCamera() const { return cameraNode; }

private:
    glitch::scene::ICameraSceneNode* cameraNode;
};

class CustomBillboardSceneNode : public glitch::collada::CRootSceneNode {
public:
    CustomBillboardSceneNode(const glitch::collada::CColladaDatabase& database, glitch::collada::SNode* node);
    // Header inline in retail: weak D1/D0 and the _ZTv0_n24_ (IAttributeExchangingObject)
    // and _ZTv0_n12_ (IReferenceCounted) thunks, and no D2. The class vtable
    // refers to all but the _ZTv0_n24_ thunks, which are kept_weak.
    virtual ~CustomBillboardSceneNode() {}

    void setParent(glitch::scene::ISceneNode* parent);
    // The key function: this file emits the class vtable, VTT and construction vtables.
    virtual void onAnimate(unsigned int time);
    void debug(glitch::video::IVideoDriver* driver);

private:
    void activateAnimation() { animationActive = true; }

    bool animationActive;                                  // +0x1bc
    bool animationLoops;                                   // +0x1bd
    unsigned int animationElapsed;                         // +0x1c0
    unsigned int animationLength;                          // +0x1c4
    unsigned int lastUpdate;                               // +0x1c8
    int parentOffsetZ;                                     // +0x1cc
};

void CustomBillboardSceneNode::setParent(glitch::scene::ISceneNode* parent)
{
    if (parent) {
        if (billboardParent != parent) {
            billboardParent = parent;
            activateAnimation();
            setVisible(true);
        }
    } else {
        billboardParent = 0;
        setVisible(false);
    }
}

// The constructor clears the animation state, stores the collada node and detaches
// itself with setParent(0), which is called directly inside the constructor.
CustomBillboardSceneNode::CustomBillboardSceneNode(const glitch::collada::CColladaDatabase& database,
                                                   glitch::collada::SNode* node)
    : glitch::collada::CRootSceneNode(database), animationActive(false), animationLoops(false),
      animationElapsed(0), animationLength(0), lastUpdate(0), parentOffsetZ(0)
{
    this->node = node;
    setParent(0);
}

// Draws the node's three axes 300 units long from its absolute position.
void CustomBillboardSceneNode::debug(glitch::video::IVideoDriver*)
{
    using glitch::core::CMatrix4;
    using glitch::core::vector3d;
    using glitch::video::SColor;

    if (!billboardParent)
        return;

    CMatrix4<float> transform(getAbsoluteTransformation());
    const vector3d<float> x(transform.mutableElement(0), transform.mutableElement(1), transform.mutableElement(2));
    const vector3d<float> y(transform.mutableElement(4), transform.mutableElement(5), transform.mutableElement(6));
    const vector3d<float> z(transform.mutableElement(8), transform.mutableElement(9), transform.mutableElement(10));
    const vector3d<float> origin = getAbsolutePosition();

    const float xEndY = x.Y * 300.0f + origin.Y;
    const float xEndZ = x.Z * 300.0f + origin.Z;
    const float xEndX = x.X * 300.0f + origin.X;
    vector3d<float> endpoint(xEndX, xEndY, xEndZ);
    GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 0, 255));

    const float yEndY = y.Y * 300.0f + origin.Y;
    const float yEndZ = y.Z * 300.0f + origin.Z;
    const float yEndX = y.X * 300.0f + origin.X;
    endpoint = vector3d<float>(yEndX, yEndY, yEndZ);
    GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 0, 255, 0));

    const float zEndY = z.Y * 300.0f + origin.Y;
    const float zEndZ = z.Z * 300.0f + origin.Z;
    const float zEndX = z.X * 300.0f + origin.X;
    endpoint = vector3d<float>(zEndX, zEndY, zEndZ);
    GS3DStuff::draw3DLineBuffered(origin, endpoint, SColor(255, 255, 0, 0));
}

// Faces the camera on the ground plane, follows the parent (raised by parentOffsetZ)
// and steps the collada animation while it runs.
void CustomBillboardSceneNode::onAnimate(unsigned int time)
{
    using glitch::core::CMatrix4;
    using glitch::core::quaternion;
    using glitch::core::SceneVector;

    if (visibility & 1) {
        const SceneVector billboardPosition = getAbsolutePosition();
        SceneVector cameraPosition = CameraManager::getInstance()->getCamera()->getAbsolutePosition();
        const SceneVector target = CameraManager::getInstance()->getCamera()->getTarget();

        SceneVector up(0.0f, 0.0f, 1.0f);
        cameraPosition.Z = 0.0f;
        SceneVector forward(target.X - cameraPosition.X, target.Y - cameraPosition.Y, 0.0f);
        forward.normalize();
        SceneVector right = forward.crossProduct(up);
        right.normalize();
        up = right.crossProduct(forward);
        up.normalize();

        CMatrix4<float> rotation(CMatrix4<float>::DoNotInitializeElements);
        rotation.setAxes(right, forward, up);
        setRotation(quaternion(rotation));

        if (billboardParent) {
            SceneVector position = billboardParent->getAbsolutePosition();
            position.Z += static_cast<float>(parentOffsetZ);
            setPosition(position);

            if (animationActive) {
                CRootSceneNode::onAnimate(animationElapsed);
                animationElapsed += time - lastUpdate;
                if (animationElapsed > animationLength) {
                    animationElapsed = 0;
                    if (!animationLoops)
                        animationActive = false;
                }
            } else {
                CRootSceneNode::onAnimate(0);
            }
        } else {
            CRootSceneNode::onAnimate(time);
        }
    }
    lastUpdate = time;
}
