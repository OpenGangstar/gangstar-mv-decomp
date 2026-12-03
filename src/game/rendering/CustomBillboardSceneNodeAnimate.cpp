// Adapted from WCH CustomBillboardSceneNode.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpts of Irrlicht 1.4.2 vector3d, matrix4 and quaternion interfaces.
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

extern "C" void* memset(void* destination, int value, unsigned int size);

namespace glitch {
namespace core {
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
}

namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}

struct SEvent;

namespace scene {
class ISceneNodeAnimator;
class ITriangleSelector;

// Primary dispatch views through the observed setter and camera target slots.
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
    virtual void addAnimator(ISceneNodeAnimator*);
    virtual void removeAnimator(ISceneNodeAnimator*);
    virtual void removeAnimators();
    virtual void addBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimator(ISceneNodeAnimator*);
    virtual void removeBindedAnimators();
    virtual void* getMaterial(unsigned) const;
    virtual unsigned getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::SceneVector& getScale() const;
    virtual void setScale(const core::SceneVector&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::SceneVector& getPosition() const;
    virtual void setPosition(const core::SceneVector&);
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
    core::SceneVector getAbsolutePosition() const;
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void setProjectionMatrix(const core::CMatrix4<float>&,bool);
    virtual const core::CMatrix4<float>& getProjectionMatrix() const;
    virtual const core::CMatrix4<float>& getViewMatrix() const;
    virtual bool onEvent(const SEvent&);
    virtual void setTarget(const core::SceneVector&);
    virtual const core::SceneVector& getTarget() const;
};
}

namespace collada {
class CRootSceneNode : public scene::ISceneNode {
public:
    void onAnimate(unsigned int time);
};
}
}

class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNode* getCamera() const { return cameraNode; }

private:
    glitch::scene::ICameraSceneNode* cameraNode;
};

namespace {
// This view covers only bytes consumed by onAnimate at its incoming this address.
struct BillboardNodeFields {
    unsigned char unobserved0To283[284];
    unsigned int visibility;
    unsigned char unobserved288To439[152];
    glitch::scene::ISceneNode* billboardParent;
    bool animationActive;
    bool animationLoops;
    unsigned char unobserved446To447[2];
    unsigned int animationElapsed;
    unsigned int animationLength;
    unsigned int lastUpdate;
    int parentOffsetZ;
};

typedef char VerifyBillboardNodeFields[
    sizeof(unsigned int) == 4 && sizeof(int) == 4 && sizeof(bool) == 1
    && sizeof(glitch::scene::ISceneNode*) == 4
    && __builtin_offsetof(BillboardNodeFields, visibility) == 284
    && __builtin_offsetof(BillboardNodeFields, billboardParent) == 440
    && __builtin_offsetof(BillboardNodeFields, animationActive) == 444
    && __builtin_offsetof(BillboardNodeFields, animationLoops) == 445
    && __builtin_offsetof(BillboardNodeFields, animationElapsed) == 448
    && __builtin_offsetof(BillboardNodeFields, animationLength) == 452
    && __builtin_offsetof(BillboardNodeFields, lastUpdate) == 456
    && __builtin_offsetof(BillboardNodeFields, parentOffsetZ) == 460 ? 1 : -1];
}

class CustomBillboardSceneNode : public glitch::collada::CRootSceneNode {
public:
    virtual ~CustomBillboardSceneNode();
    virtual void onAnimate(unsigned int time);
};

void CustomBillboardSceneNode::onAnimate(unsigned int time)
{
    using glitch::core::CMatrix4;
    using glitch::core::quaternion;
    using glitch::core::SceneVector;

    BillboardNodeFields& fields = *reinterpret_cast<BillboardNodeFields*>(this);
    const unsigned int visibility = fields.visibility;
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

        const glitch::scene::ISceneNode* billboardParent =
            fields.billboardParent;
        if (billboardParent) {
            SceneVector position = billboardParent->getAbsolutePosition();
            position.Z += static_cast<float>(fields.parentOffsetZ);
            setPosition(position);

            bool& animationActive = fields.animationActive;
            if (animationActive) {
                unsigned int& animationTime = fields.animationElapsed;
                CRootSceneNode::onAnimate(animationTime);
                animationTime += time - fields.lastUpdate;
                if (animationTime > fields.animationLength) {
                    animationTime = 0;
                    if (!fields.animationLoops)
                        animationActive = false;
                }
            } else {
                CRootSceneNode::onAnimate(0);
            }
        } else {
            CRootSceneNode::onAnimate(time);
        }
    }
    fields.lastUpdate = time;
}
