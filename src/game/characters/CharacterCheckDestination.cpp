// Character::checkDestination(), Miami reconstruction.
// Reconstructed from Miami retail assembly (no WCH counterpart). Partial ABI views only;
// virtual slots and field names describe observed use, not recovered identities.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// Altered excerpt of Irrlicht 1.4.2 vector3d.h: partial value interface only.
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
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d& operator=(const vector3d& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
};
} namespace scene {
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
};
} }
typedef glitch::core::vector3d<float> Vector3;

class b2Shape;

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
    virtual LevelObject* getAIDestination();   // slot 8 (+32)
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
    virtual Vector3 GetPosition() const;       // slot 23 (+92)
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
    virtual void slot40();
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
    virtual void slot66();
    virtual bool getVehicle();                 // slot 67 (+268)

    bool TestRay(const Vector3& from, const Vector3& to, bool a, bool b, bool c,
                 Vector3* hit, Vector3* normal, b2Shape** shape, Vector3* lastFree);
};

class Character : public LevelObject {
public:
    void checkDestination();
    void setDestinationFromAIDestination(LevelObject* destination);
    void checkDistance(Vector3 destination);

    unsigned char unknown4[0x2e8 - 4];
    glitch::scene::ISceneNode* mountNode;       // 0x2e8
    unsigned char unknown2ec[0x514 - 0x2ec];
    Vector3 destination;                        // 0x514
    Vector3 reachableDestination;               // 0x520
    unsigned char unknown52c[0x558 - 0x52c];
    LevelObject* vehicle;                       // 0x558
    unsigned char unknown55c[0x584 - 0x55c];
    unsigned int stateFlags;                    // 0x584
};

void Character::checkDestination()
{
    if (LevelObject* aiDestination = getAIDestination())
        setDestinationFromAIDestination(aiDestination);

    Vector3 hit;
    Vector3 lastFree;
    bool blocked;
    if ((stateFlags & 0x400) && getVehicle()) {
        const Vector3& from = vehicle->GetPosition();
        LevelObject* currentVehicle = vehicle;
        const Vector3& to = destination - currentVehicle->GetPosition();
        blocked = currentVehicle->TestRay(from, to, false, false, true, &hit, 0, 0, &lastFree);
    } else {
        Vector3 from = mountNode->getAbsolutePosition();
        from.Z += (from.Z - GetPosition().Z) * -0.5f;
        const Vector3 to = destination - from;
        blocked = TestRay(from, to, false, false, true, &hit, 0, 0, &lastFree);
    }

    if (blocked)
        reachableDestination = destination;
    else
        reachableDestination = lastFree;
    checkDistance(destination);
}
