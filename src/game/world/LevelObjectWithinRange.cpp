// Research reconstruction of LevelObject::isWithinRange from pinned WCH LevelObject.cpp.
// MIT reference notice: src/game/world/WCH-LICENSE.txt. Partial virtual views only.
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


// Altered vector excerpt: actual Miami namespace and consumed length/distance operations.
extern "C" double sqrt(double);
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X,Y,Z;
    vector3d(T x,T y,T z) : X(x),Y(y),Z(z) {}
    vector3d(const vector3d& other) : X(other.X),Y(other.Y),Z(other.Z) {}
    T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X*X+Y*Y+Z*Z))); }
    T getDistanceFrom(const vector3d& other) const {
        return vector3d(X-other.X,Y-other.Y,Z-other.Z).getLength();
    }
};
class quaternion;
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
    bool isWithinRange(float);
};
class CameraManager {
public:
    static CameraManager* getInstance();
    glitch::scene::ICameraSceneNode* getCamera() const { return cameraNode; }
private:
    glitch::scene::ICameraSceneNode* cameraNode; // observed first pointer only; full manager extent unknown here.
};
bool LevelObject::isWithinRange(float range)
{
    const CameraVector& cameraPosition=CameraManager::getInstance()->getCamera()->getPosition();
    const CameraVector objectPosition=GetPosition();
    return cameraPosition.getDistanceFrom(objectPosition)<=range;
}
