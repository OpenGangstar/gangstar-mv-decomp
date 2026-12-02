// Miami CameraManager::update(int) research reconstruction.
// WCH update(float) is a semantic lead, not a same-signature/body match.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.
// Standalone partial ABI views; complete class layouts and original TU order unknown.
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
    vector3d() : X(0),Y(0),Z(0) {}
    vector3d(T x,T y,T z) : X(x),Y(y),Z(z) {}
    vector3d(const vector3d& other) : X(other.X),Y(other.Y),Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X=other.X;Y=other.Y;Z=other.Z;return *this; }
    vector3d operator+(const vector3d& other) const { return vector3d(X+other.X,Y+other.Y,Z+other.Z); }
    vector3d& normalize();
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
};
class Character : public LevelObject {};
class IMapTrackable { public: virtual int getMarkerType() = 0; };
class Player : public IMapTrackable, public Character {
public:
    static Player* s_player; // observed external NOBITS storage, not a runtime value claim
};
class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(LevelObject*,int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int,int);
    virtual void updatePosition(float,const CameraVector&,float,CameraVector&,CameraVector&,float,float);
    virtual void debug(glitch::video::IVideoDriver*) = 0;
    virtual void zoom(float);
    virtual void goToSide(bool);
    const CameraVector& getPosition() const;
    const CameraVector& getLookAt() const;
    float getHeight(CameraVector) const;
};
class Explosion { public: static CameraVector updateShakeFx(int); };
class SoundManager {
public:
    static SoundManager* getInstance();
    void setListenerPos(const CameraVector&,const CameraVector&,const CameraVector&);
};
template<class T> class AnimatableType {
public:
    void update(float);
    T start;
    T end;
    T current;
    float progress;
    int interpolationMode;
    bool interpolate;
    float duration;
};
class CameraManager {
public:
    void update(int);
    void updateFreeLook(int);
    void startPositionTransition(CameraVector,float);
    void startLookAtTransition(CameraVector,float);
private:
    glitch::scene::ICameraSceneNode* cameraNode;
    unsigned int mode4;
    Camera* currentCamera;
    Camera* followCamera12;
    Camera* vehicleCamera16;
    Camera* flyingCamera20;
    Camera* fpsCamera24;
    Camera* debugCamera28;
    unsigned int unobserved32;
    unsigned char unknown36;
    bool unknown37;
    bool unknown38;
    unsigned char unknown39;
    AnimatableType<CameraVector> positionTransition;
    AnimatableType<CameraVector> targetTransition;
};
void CameraManager::update(int milliseconds)
{
    if (!currentCamera)
        return;
    const float elapsed = milliseconds * 0.001f;
    currentCamera->update(elapsed);
    if (unknown37 && positionTransition.interpolationMode == 1
        && positionTransition.progress >= 1.0f
        && targetTransition.interpolationMode == 1
        && targetTransition.progress >= 1.0f) {
        currentCamera->enter();
        unknown37 = false;
    }
    updateFreeLook(milliseconds);
    if (!unknown37) {
        startPositionTransition(currentCamera->getPosition(),0.1f);
        startLookAtTransition(currentCamera->getLookAt(),0.1f);
    }
    positionTransition.update(elapsed);
    targetTransition.update(elapsed);
    const CameraVector shake = Explosion::updateShakeFx(milliseconds);
    const float height = currentCamera->getHeight(currentCamera->getPosition());
    CameraVector position = positionTransition.current + shake;
    if (currentCamera->isOnWater() && position.Z < 25.0f) {
        position.Z = 25.0f;
    } else if (mode4 <= 1 && height > position.Z - 50.0f) {
        position.Z = height + 50.0f;
    }
    cameraNode->setPosition(position);
    cameraNode->setTarget(targetTransition.current + shake);
    cameraNode->updateAbsolutePosition(false);
    const CameraVector& nodeTarget = cameraNode->getTarget();
    const CameraVector& nodePosition = cameraNode->getPosition();
    CameraVector direction(nodeTarget.X-nodePosition.X,nodeTarget.Y-nodePosition.Y,0.0f);
    direction.normalize();
    if (unknown38) {
        SoundManager* const sound = SoundManager::getInstance();
        sound->setListenerPos(Player::s_player->GetPosition(),direction,CameraVector(0.0f,0.0f,1.0f));
    }
}
