// Character::updateCoverMovementDirection(float), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// virtual slots and field names describe observed use, not recovered identities.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h/quaternion.h: partial value interfaces only.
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
const float PI = 3.14159265359f;
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
};
class quaternion {
public:
    float X, Y, Z, W;
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    vector3d<float> operator*(const vector3d<float>& v) const;
};
} }
typedef glitch::core::vector3d<float> Vector3;

class Camera {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual const Vector3& getAbsolutePosition() const; // slot 40 (+160)
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual const Vector3& getTarget() const;           // slot 66 (+264)
};

class CameraManager {
public:
    static CameraManager* getInstance();
    Camera* camera;                                     // 0x00
};

class Character {
public:
    void updateCoverMovementDirection(float angle);
    unsigned char unknown0[0x3d6];
    bool coverForward;                                  // 0x3d6
    bool coverMoving;                                   // 0x3d7
    unsigned char unknown3d8[0x3f4 - 0x3d8];
    Vector3 coverNormal;                                // 0x3f4
    Vector3 movementNormal;                             // 0x400
    unsigned char unknown40c[0x418 - 0x40c];
    Vector3 cameraDirection;                            // 0x418
};

void Character::updateCoverMovementDirection(float angle)
{
    if (coverMoving) {
        movementNormal = coverNormal;
        cameraDirection = CameraManager::getInstance()->camera->getTarget()
            - CameraManager::getInstance()->camera->getAbsolutePosition();
        cameraDirection.normalize();
        coverMoving = false;
    }

    glitch::core::quaternion rotation;
    rotation.fromAngleAxis(-(angle - glitch::core::PI), Vector3(0.0f, 0.0f, 1.0f));
    Vector3 rotated;
    rotated = rotation * cameraDirection;
    const Vector3 side(-movementNormal.Y, movementNormal.X, 0.0f);
    coverForward = side.dotProduct(rotated) > 0.0f;
}
