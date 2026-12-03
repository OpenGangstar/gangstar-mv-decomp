// Research adaptation of pinned WCH Vehicle::getVelDirec; game license retained
// at src/game/world/WCH-LICENSE.txt. Standalone partial ABI view, not a shared header.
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

extern "C" double sqrt(double);
// Direct ARM EABI import used by the pinned WCH reconstruction; no helper body.
extern "C" float __aeabi_fmul(float, float) __attribute__((const));
// Altered Irrlicht excerpt: only observed three-float value/copy/length operations.
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T getLength() const { return (T)sqrt((double)(X*X + Y*Y + Z*Z)); }
};
} }
namespace glitch { namespace core { class quaternion; } namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;

// Primary virtual prefix through GetFront, proven from the complete Vehicle table.
// Uncalled return declarations remain provisional; consumed getters return a 12-byte value.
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
    virtual CameraVector GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual CameraVector GetRight() const;
    virtual CameraVector GetFront() const;
    bool isEnabled() const;
};

// Scalar-address views, not complete Vehicle or Box2D object declarations.
// Only observed offsets are used; no allocated padding or whole-object size is asserted.
class b2Body;
static inline const b2Body* collisionBodyOf(const void* vehicle)
{
    return *reinterpret_cast<b2Body* const*>(reinterpret_cast<const unsigned char*>(vehicle) + 592);
}
static inline float velocityComponent(const b2Body* body, unsigned int offset)
{
    return *reinterpret_cast<const float*>(reinterpret_cast<const unsigned char*>(body) + offset);
}
class Vehicle : public LevelObject {
public:
    int getVelDirec();
};
int Vehicle::getVelDirec()
{
    if (isEnabled()) {
        const b2Body* body = collisionBodyOf(this);
        const float velocityY = velocityComponent(body,68);
        const float velocityX = velocityComponent(body,64);
        const CameraVector velocity(velocityX, velocityY, 0.0f);
        const CameraVector front = GetFront();
        const float frontX = front.X;
        const float frontY = front.Y;
        const float frontZ = front.Z;
        if (velocity.getLength() > 0.00001f) {
            const float x = __aeabi_fmul(frontX, velocity.X);
            const float y = __aeabi_fmul(velocity.Y, frontY);
            const float z = frontZ * velocity.Z;
            const float alignment = (x+y)+z;
            if (alignment == 0.0f)
                return 2;
            if (alignment > 0.0f)
                return 1;
            return 3;
        }
    }
    return 0;
}
