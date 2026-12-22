// Character::calculateRotation(float, float), Miami reconstruction.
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
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d& normalize();
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    vector3d crossProduct(const vector3d& p) const
    {
        return vector3d(Y * p.Z - Z * p.Y, Z * p.X - X * p.Z, X * p.Y - Y * p.X);
    }
};
class quaternion {
public:
    float X, Y, Z, W;
    quaternion operator*(const quaternion& other) const;
    vector3d<float> operator*(const vector3d<float>& v) const;
};
} namespace scene {
class ISceneNode {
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
    virtual const core::quaternion& getRotation() const; // slot 38 (+152)
};
} }
typedef glitch::core::vector3d<float> Vector3;

// Compiler-specialised quaternion::set(x, y, z) with the remaining Euler angles constant.
void quaternionSetClone(glitch::core::quaternion* q, float angle)
    __asm__("_ZN6glitch4core10quaternion3setEfff.clone.1");

class CameraManager {
public:
    static CameraManager* getInstance();
    const Vector3& getPosition() const;
};

class Character {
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
    virtual Vector3 GetPosition() const;  // slot 23 (+92)
    virtual void slot24();
    virtual void slot25();
    virtual Vector3 GetFront() const;     // slot 26 (+104)

    glitch::core::quaternion calculateRotation(float angle, float unused);
    bool isLocked() const;

    unsigned char unknown4[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode; // 0x10
    unsigned char unknown14[0x674 - 0x14];
    bool invertRotation;                  // 0x674
};

glitch::core::quaternion Character::calculateRotation(float angle, float)
{
    Vector3 toCharacter = GetPosition() - CameraManager::getInstance()->getPosition();
    toCharacter = toCharacter.normalize();
    Vector3 side = (-toCharacter).crossProduct(Vector3(0.0f, 0.0f, 1.0f));
    side = side.normalize();

    glitch::core::quaternion rotation;
    quaternionSetClone(&rotation, angle);
    const Vector3 front = rotation * GetFront();

    float turn = -side.dotProduct(front) * (invertRotation ? -1.0f : 1.0f);
    if (isLocked()) {
        if (turn > 0.1f)
            turn = 0.1f;
        else if (turn < -0.1f)
            turn = -0.1f;
    }

    glitch::core::quaternion delta;
    quaternionSetClone(&delta, turn);
    return sceneNode->getRotation() * delta;
}
