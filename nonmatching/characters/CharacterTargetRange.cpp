// Research reconstruction from MIT-licensed WCH Character.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984. Notice: src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only; no full hierarchy, object-size or ODR claim.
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
extern "C" float acosf(float);
namespace glitch { namespace core {
// Altered Irrlicht value interface; nontrivial copy preserves observed hidden-result ABI.
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d& other) const { return vector3d(X-other.X,Y-other.Y,Z-other.Z); }
    T getLength() const { return static_cast<T>(sqrt(static_cast<double>(X*X+Y*Y+Z*Z))); }
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X*other.X + Y*other.Y + Z*other.Z; }
};
class quaternion;
} namespace scene { class ISceneNode; } }
typedef glitch::core::vector3d<float> CameraVector;
// Actual primary dispatch prefix through GetFront104; uncalled signatures provisional.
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
};

class Character : public LevelObject {
public:
    bool isTargetInRange(float range, float degrees);
private:
    // Unobserved real storage at bytes4..1611, not reconstructed member identities.
    unsigned char unobserved4[1608];
    LevelObject* rangeTarget1612; // distinct from aiGetTarget's byte1240 pointer.
};

bool Character::isTargetInRange(float range, float degrees)
{
    if (!rangeTarget1612)
        return false;
    CameraVector direction = rangeTarget1612->GetPosition() - GetPosition();
    if (direction.getLength() <= range) {
        direction.normalize();
        CameraVector front = GetFront();
        // Actual temporary receives direction.Z before the ordinary dot product.
        front.Z = direction.Z;
        const float dot = direction.dotProduct(front);
        const float lower = -1.0f;
        const float upper = 1.0f;
        const float* bounded = dot < lower ? &lower : &dot;
        bounded = *bounded < upper ? bounded : &upper;
        const float degreesPerRadian = 180.0f / 3.14159265358979323846f;
        const float angle = acosf(*bounded) * degreesPerRadian;
        const float minimum = -degrees;
        if (angle < degrees) {
            bool within = false;
            if (minimum < angle)
                within = true;
            return within;
        }
    }
    return false;
}
