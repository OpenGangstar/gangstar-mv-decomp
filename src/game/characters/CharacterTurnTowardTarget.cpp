// Miami Character::turnTowardTarget(LevelObject*,float) research.
// WCH matched Character.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984 is the algorithm lead.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.
// Partial ABI declarations; no complete inheritance, original TU or metadata claim.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial three-component value interface only.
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


namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X,Y,Z;
    vector3d(T x,T y,T z) : X(x),Y(y),Z(z) {}
    vector3d(const vector3d& other) : X(other.X),Y(other.Y),Z(other.Z) {}
    vector3d operator-(const vector3d& other) const { return vector3d(X-other.X,Y-other.Y,Z-other.Z); }
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X*other.X+Y*other.Y+Z*other.Z; }
};
class quaternion {
public:
    float X,Y,Z,W;
    quaternion operator*(const quaternion& other) const;
};
// Reconstruction-only direct machine-ABI interface, not the original SDK prototype.
// ARM sixteen-byte hidden result r0 and angle r1 match the actual initializer's this/Z.
// Native member-reference return differs at the language level; the caller consumes
// the fully initialized hidden object, whose lifetime stays in this nested expression.
// There is no adapter implementation or synthetic callee, only the exact native label.
quaternion nativeZRotation(float z) __asm__("_ZN6glitch4core10quaternion3setEfff.clone.1");
template<class T> class CMatrix4;
} namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene { class ISceneNode; class ISceneNodeAnimator; }
}
typedef glitch::core::vector3d<float> CameraVector;
namespace glitch { namespace scene {
// Observed consumed primary dispatch prefix, without the unproved full hierarchy.
// Uncalled parameter/return declarations remain provisional; no metadata is emitted.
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
    virtual const CameraVector& getScale() const;
    virtual void setScale(const CameraVector&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
};
} }
class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int,void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int,glitch::scene::ISceneNode*,int,void**);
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
    virtual void setProperty(int,int);
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
protected:
    unsigned char unobserved4[12];
    glitch::scene::ISceneNode* sceneNode; // observed byte16 pointer, not complete layout
};

class Character : public LevelObject {
public:
    bool turnTowardTarget(LevelObject* object,float step);
};

bool Character::turnTowardTarget(LevelObject* object,float step)
{
    CameraVector direction = GetPosition() - object->GetPosition();
    direction.normalize();
    const CameraVector right = GetRight();
    const float dot = right.dotProduct(direction);
    const float sign = dot > 0.0f ? 1.0f : -1.0f;
    const float radiansPerDegree = 0.017453292519943295f;
    sceneNode->setRotation(sceneNode->getRotation()
        * glitch::core::nativeZRotation(sign * step * -radiansPerDegree));
    return dot < 0.01f && dot > -0.01f;
}
