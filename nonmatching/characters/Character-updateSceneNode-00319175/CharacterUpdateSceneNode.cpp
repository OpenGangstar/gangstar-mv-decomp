// Character::updateSceneNode(), Miami reconstruction.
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
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T dotProduct(const vector3d& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
};
class quaternion {
public:
    float X, Y, Z, W;
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    quaternion& rotationFromTo(const vector3d<float>& from, const vector3d<float>& to);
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
    virtual void slot38();
    virtual void setRotation(const core::quaternion& rotation);   // slot 39 (+156)
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // slot 41 (+164)
    core::vector3d<float> getAbsolutePosition() const;
};
} }
typedef glitch::core::vector3d<float> Vector3;

struct PhysicInfo {
    unsigned char unknown0[40];
    Vector3 normal;                    // 0x28
    bool onGround;                     // 0x34
};
struct PhysicAttributes {
    unsigned char unknown0[48];
    PhysicInfo* info;                  // 0x30
};
struct PhysicBody {
    unsigned char unknown0[4];
    float x, y;                        // 0x04, 0x08
};

class LevelObject {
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
    virtual Vector3 GetPosition() const;                          // slot 23 (+92)
    virtual const glitch::core::quaternion& GetRotation() const;  // slot 24 (+96)
    virtual void slot25();
    virtual void slot26();
    virtual void SetPosition(const Vector3& position);            // slot 27 (+108)
};

class Character : public LevelObject {
public:
    void updateSceneNode();
    bool isInAVehicle() const;

    unsigned char unknown4[0x10 - 4];
    glitch::scene::ISceneNode* sceneNode;     // 0x10
    unsigned char unknown14[0x18 - 0x14];
    PhysicAttributes* physics;                // 0x18
    unsigned char unknown1c[0x2e8 - 0x1c];
    glitch::scene::ISceneNode* mountNode;     // 0x2e8
    unsigned char unknown2ec[0x2f0 - 0x2ec];
    glitch::scene::ISceneNode* shadowNode;    // 0x2f0
    unsigned char unknown2f4[0x328 - 0x2f4];
    int state;                                // 0x328
    unsigned char unknown32c[0x54c - 0x32c];
    float groundHeight;                       // 0x54c
    PhysicBody* body;                         // 0x550
};

void Character::updateSceneNode()
{
    if (!isInAVehicle() && body) {
        PhysicBody* current = body;
        LevelObject::SetPosition(Vector3(current->x * 100.0f, current->y * 100.0f, GetPosition().Z));
    }
    sceneNode->setRotation(GetRotation());

    Vector3 shadowPosition;
    if (state == 8)
        shadowPosition = mountNode->getAbsolutePosition();
    else
        shadowPosition = sceneNode->getAbsolutePosition();
    shadowPosition.Z = groundHeight + 3.0f;
    shadowNode->setPosition(shadowPosition);

    if (physics->info->onGround) {
        glitch::core::quaternion rotation;
        if (physics->info->normal.dotProduct(Vector3(0.0f, 0.0f, 1.0f)) <= -1.0f)
            rotation.fromAngleAxis(glitch::core::PI, Vector3(0.0f, 0.0f, 1.0f));
        else
            rotation.rotationFromTo(physics->info->normal, Vector3(0.0f, 0.0f, 1.0f));
        shadowNode->setRotation(rotation);
    }
}
