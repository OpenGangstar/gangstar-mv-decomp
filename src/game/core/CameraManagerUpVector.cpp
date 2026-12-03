// Miami CameraManager::updateUpVector(float) reconstruction from pinned WCH reference.
// WCH source commit: 69988911f45f44aa0abe5305ed57be7161e1d984.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.
// Standalone partial ABI views; no complete hierarchy, object size or ODR claim.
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
};
class quaternion {
public:
    float X,Y,Z,W;
    quaternion() : X(0),Y(0),Z(0),W(1) {}
    quaternion& fromAngleAxis(float angle,const vector3d<float>& axis);
    vector3d<float> operator*(const vector3d<float>& vector) const;
};
template<class T> class CMatrix4;
} namespace video { class IVideoDriver; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene { class ISceneNode; class ISceneNodeAnimator; class ITriangleSelector; }
struct SEvent;
}
typedef glitch::core::vector3d<float> CameraVector;
namespace glitch { namespace scene {
// Observed consumed primary dispatch prefix, without the unproved full hierarchy.
// Uncalled parameter/return declarations remain provisional; no metadata is emitted.
class ICameraSceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*);
    virtual ~ICameraSceneNode();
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
    virtual const CameraVector& getPosition() const;
    virtual void setPosition(const CameraVector&);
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
    virtual void setProjectionMatrix(const core::CMatrix4<float>&,bool);
    virtual const core::CMatrix4<float>& getProjectionMatrix() const;
    virtual const core::CMatrix4<float>& getViewMatrix() const;
    virtual bool onEvent(const SEvent&);
    virtual void setTarget(const CameraVector&);
    virtual const CameraVector& getTarget() const;
    virtual ISceneNode* getTargetNode() const;
    virtual ISceneNode* getTargetNode();
    virtual void setUpVector(const CameraVector&);
};
} }
class CameraManager {
public:
    const CameraVector& getLookAt() const;
    const CameraVector& getPosition() const;
    void updateUpVector(float angle);
private:
    glitch::scene::ICameraSceneNode* cameraNode; // observed byte0; current Camera is separately at8
};

void CameraManager::updateUpVector(float angle)
{
    const CameraVector& lookAt = getLookAt();
    CameraVector direction = lookAt - getPosition();
    direction.normalize();
    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(angle,direction);
    cameraNode->setUpVector(rotation * CameraVector(0.0f,0.0f,1.0f));
}
