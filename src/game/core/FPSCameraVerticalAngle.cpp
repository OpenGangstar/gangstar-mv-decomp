// Adapted from pinned WCH FPSCamera::incVerticalAngle; MIT notice retained
// in src/game/world/WCH-LICENSE.txt. Standalone partial class views; no metadata emitted.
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
    vector3d operator*(T scalar) const { return vector3d(X*scalar, Y*scalar, Z*scalar); }
    vector3d operator+(const vector3d& other) const { return vector3d(X+other.X, Y+other.Y, Z+other.Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X-other.X, Y-other.Y, Z-other.Z); }
    vector3d& normalize();
    void rotateXYBy(double, const vector3d&);
    T dotProduct(const vector3d& other) const { return X*other.X + Y*other.Y + Z*other.Z; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
};
} }
namespace glitch { namespace core { class quaternion; } namespace scene { class ISceneNode; } namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;

class LevelObject;
// Actual Camera prefix:44 bytes; no complete FPSCamera extent is asserted.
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
protected:
    LevelObject* target;
    CameraVector position,lookAt;
    unsigned char state32,state33;
    unsigned int unknown36,unknown40;
};
class FPSCamera : public Camera {
public:
    void incVerticalAngle(float);
private:
    float verticalAngle; //44, independently consumed by FPS update and constructors.
};
void FPSCamera::incVerticalAngle(float delta)
{
    if ((delta > 0.0f && verticalAngle < 30.0f) ||
        (delta < 0.0f && verticalAngle > -55.0f))
        verticalAngle = delta + verticalAngle;
}
