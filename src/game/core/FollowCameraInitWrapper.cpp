// Miami-specific ordinary-source reconstruction; pinned WCH Camera/FollowCamera
// headers and methods are context references, not equivalent bodies.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.
// Isolated partial interfaces only; no whole-program ODR or complete class size claim.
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

// Altered partial vector interface: Miami namespace; only consumed operations retained.
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X=other.X; Y=other.Y; Z=other.Z; return *this; }
};
} }
namespace glitch { namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;
class PhysicAttributes;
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
    virtual CameraVector getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual CameraVector GetPosition() const;
};

class Camera {
public:
    virtual bool isOnWater() const;
    virtual void init(LevelObject*, int) = 0;
    virtual void update(float) = 0;
    virtual void enter();
    virtual void exit();
    virtual CameraVector getFacing() const;
    virtual void updateAngles(int, int);
    virtual void updatePosition(float, const CameraVector&, float, CameraVector&, CameraVector&, float, float);
    virtual void debug(glitch::video::IVideoDriver*) = 0;
    virtual void zoom(float);
    virtual void goToSide(bool);
protected:
    LevelObject* target; // actual Camera::init store at4
    CameraVector position; // 8
    CameraVector lookAt; // 20
    unsigned char unknownState32;
    unsigned char unobserved33[3];
    unsigned int unobserved36, unobserved40;
    static PhysicAttributes* s_physicAttr; // observed external storage identity only
};

class FollowCamera : public Camera {
public:
    // Actual undefined update before selected init isolates key ownership in this TU.
    // This is not a claim about original translation-unit declaration order.
    virtual void update(float);
    virtual void init(LevelObject*, int);
    void _init(LevelObject*, int);
private:
    unsigned char unknownState44;
};

void FollowCamera::init(LevelObject* owner, int mode)
{
    _init(owner, mode);
    unknownState44 = 0;
    unknownState32 = 0;
}
