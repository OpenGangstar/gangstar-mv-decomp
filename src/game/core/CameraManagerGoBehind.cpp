// Miami CameraManager::goBehind reconstruction from pinned WCH game source.
// MIT reference notice: src/game/world/WCH-LICENSE.txt.
// Partial ABI views only; complete class layout and original TU order unknown.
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


// Altered partial vector interface: Miami namespace and consumed operations only.
namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X=other.X; Y=other.Y; Z=other.Z; return *this; }
};
} }
namespace glitch { namespace video { class IVideoDriver; } }
typedef glitch::core::vector3d<float> CameraVector;
class LevelObject;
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
    const CameraVector& getPosition() const;
    const CameraVector& getLookAt() const;
};
// Consumed zero-adjustment Camera base protocol proven by caller and native constructor.
class FollowCamera : public Camera {
public:
    void goBehind(LevelObject* object);
};

template<class T> class AnimatableType {
public:
    void begin(const T& from, T to, float time)
    {
        start = from;
        current = from;
        end = to;
        progress = 0.0f;
        interpolationMode = 1;
        duration = time;
        interpolate = true;
    }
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
    void goBehind(LevelObject* object);
private:
    void* cameraNode0;
    int mode4;
    Camera* currentCamera; // actual pointer at8, not WCH vehicleCamera member
    FollowCamera* followCamera12;
    Camera* vehicleCamera16;
    Camera* flyingCamera20;
    Camera* fpsCamera24;
    Camera* debugCamera28;
    unsigned int unobserved32;
    unsigned char unknown36;
    bool unknown37;
    unsigned char unknown38;
    unsigned char unknown39;
    AnimatableType<CameraVector> positionTransition; // observed40..91
    AnimatableType<CameraVector> targetTransition; // observed92..143
};
void CameraManager::goBehind(LevelObject* object)
{
    const CameraVector position = followCamera12->getPosition();
    const CameraVector lookAt = followCamera12->getLookAt();
    followCamera12->goBehind(object);
    positionTransition.begin(position, followCamera12->getPosition(), 0.3f);
    targetTransition.begin(lookAt, followCamera12->getLookAt(), 0.3f);
    unknown37 = true; // observed Miami-only byte37 state; original semantic name unknown
}
