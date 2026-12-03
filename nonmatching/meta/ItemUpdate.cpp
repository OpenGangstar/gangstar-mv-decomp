// Algorithm adapted from WCH Item.cpp:280 at 69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference notice: src/game/world/WCH-LICENSE.txt.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: consumed vector operations only.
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
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T getDistanceFromSQ(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }
};
class quaternion;
template<class T> class CMatrix4;
}
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {
class ISceneNodeAnimator;

// Only the aligned control word read by the update guard is described here.
class ISceneNode {
public:
    unsigned char unobserved0[284];
    unsigned int updateFlags;
};

// Observed camera scene-node dispatch prefix. Uncalled signatures are provisional.
class ICameraSceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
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
    virtual void removeBindedAnimators();
    virtual void removeAllBindedAnimators();
    virtual void* getMaterial(unsigned) const;
    virtual unsigned getMaterialCount() const;
    virtual void notifyMaterialChanged();
    virtual const core::vector3d<float>& getScale() const;
    virtual void setScale(const core::vector3d<float>&);
    virtual const core::quaternion& getRotation() const;
    virtual void setRotation(const core::quaternion&);
    virtual const core::vector3d<float>& getPosition() const;
};
}
}

typedef glitch::core::vector3d<float> PositionVector;

// Isolated ABI view through virtual GetPosition. The qualified Update call is direct.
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
    virtual int getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual PositionVector GetPosition() const;
    void Update(int elapsed);

protected:
    unsigned short statusFlags;
    unsigned char unobserved6[10];
    glitch::scene::ISceneNode* sceneNode;
};

class Transformation : public LevelObject {
public:
    virtual PositionVector GetPosition() const;
};

class CameraManager {
public:
    static CameraManager* getInstance();

    glitch::scene::ICameraSceneNode* getCamera() const { return cameraNode; }

private:
    glitch::scene::ICameraSceneNode* cameraNode;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    unsigned char unobserved0[4];
    int wantedLevel;
};

class Item : public Transformation {
public:
    // The retail method occupies slot 160, beyond the virtual prefix used here.
    void Update(int elapsed);

private:
    bool unlocked() const;
    void lock();
    void unlock();
    void show();
    void hide();

    // Includes unmeasured storage of the native bases. No complete layout is implied.
    unsigned char unobserved20[60];
    int itemKind;
    unsigned int unlockDuration;
    unsigned int unlockElapsed;
};

void Item::Update(int elapsed)
{
    if (sceneNode && (sceneNode->updateFlags & 1))
        LevelObject::Update(elapsed);

    if (unlocked()) {
        if (itemKind == 5 && WantedLevelManager::getInstance()->wantedLevel == 0) {
            lock();
            unlockElapsed = unlockDuration - 1;
            return;
        }

        const PositionVector itemPosition = GetPosition();
        const float distanceSquared = itemPosition.getDistanceFromSQ(
            CameraManager::getInstance()->getCamera()->getPosition());
        if ((statusFlags & 2) == 0) {
            if (distanceSquared <= 25000000.0f)
                show();
        } else if (distanceSquared > 25000000.0f) {
            hide();
        }
    } else if (itemKind != 5 || WantedLevelManager::getInstance()->wantedLevel != 0) {
        unlockElapsed += elapsed;
        if (unlockElapsed >= unlockDuration && unlockDuration != 0)
            unlock();
    }
}
