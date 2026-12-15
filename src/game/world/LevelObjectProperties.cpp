// Reconstructed from Miami retail assembly, with names from the WCH
// LevelObject interface where the symbol matches.
// Partial Miami ABI view: metatype byte at +36, packed property halfword at
// +40 (bits 0-1 frame actions, bits 2-5 map icon), scene node at +16.
// Unnamed virtual slots are placeholders for the methods getProperty queries.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
template <class T> struct aabbox3d {
    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
} // namespace core

namespace scene {
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12();
    virtual const core::aabbox3d<float>& getTransformedBoundingBox() const; // +52
};
} // namespace scene
} // namespace glitch

typedef glitch::core::vector3d<float> vector3df;

class LevelObject {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5();
    virtual int propertySlot6() const;  // +24, property 101
    virtual void slot7();
    virtual int propertySlot8() const;  // +32, property 80
    virtual void slot9();
    virtual int propertySlot10() const; // +40, property 103
    virtual void slot11();
    virtual int propertySlot12() const; // +48, property 121
    virtual void slot13(); virtual void slot14(); virtual void slot15(); virtual void slot16();
    virtual void slot17(); virtual void slot18(); virtual void slot19(); virtual void slot20();
    virtual void slot21(); virtual void slot22();
    virtual vector3df getExtent() const; // +92

    void aiSetTarget(LevelObject* target);
    void aiSetVehicle(LevelObject* vehicle);
    vector3df getLinearVelocity() const;
    int GetMetatype() const;
    int getMapIcon() const;
    void setMapIcon(int icon);
    int getFrameActions() const;
    void setFrameActions(int actions);
    int getProperty(int id) const;
    float getHeight() const;
    const glitch::core::aabbox3d<float>& getBoundingBox();
    int applyDamage(int amount, int type, LevelObject* source);
    int setAnimation(int id, int speed, bool a, int b, bool c);
    int setAnimation(int id, float speed, bool a, int b, int c);
    int playSFX(int id);
    void setNextAnimation(int id, int speed, bool a, int b, bool c);
    void setProperty(int id, int value);

private:
    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unknown20[16];
    unsigned char metatype;               // +36
    unsigned char unknown37[3];
    // +40: bits 0-1 frame actions (3 = none), bits 2-5 map icon (15 = none).
    unsigned short packedProperties;
};

void LevelObject::aiSetTarget(LevelObject*) {}
void LevelObject::aiSetVehicle(LevelObject*) {}

vector3df LevelObject::getLinearVelocity() const
{
    return vector3df(0, 0, 0);
}

int LevelObject::GetMetatype() const
{
    return metatype;
}

int LevelObject::getMapIcon() const
{
    int icon = packedProperties & 0x3c;
    return icon == 0x3c ? -1 : (icon >> 2) + 44;
}

void LevelObject::setMapIcon(int icon)
{
    packedProperties &= ~0x3c;
    if (icon < 0 || icon == 60)
        packedProperties |= 0x3c;
    else
        packedProperties |= ((icon - 44) << 2) & 0x3c;
}

int LevelObject::getFrameActions() const
{
    int actions = packedProperties & 3;
    return actions == 3 ? -1 : actions;
}

void LevelObject::setFrameActions(int actions)
{
    packedProperties &= ~3;
    if (actions < 0 || actions == 3)
        packedProperties |= 3;
    else
        packedProperties |= actions & 3;
}

int LevelObject::getProperty(int id) const
{
    switch (id) {
    case 80: return propertySlot8() != 0;
    case 101: return propertySlot6() != 0;
    case 103: return propertySlot10() != 0;
    case 121: return propertySlot12() != 0;
    default: return 0;
    }
}

float LevelObject::getHeight() const
{
    return getExtent().Z;
}

const glitch::core::aabbox3d<float>& LevelObject::getBoundingBox()
{
    return sceneNode->getTransformedBoundingBox();
}

int LevelObject::applyDamage(int, int, LevelObject*) { return 0; }
int LevelObject::setAnimation(int, int, bool, int, bool) { return 0; }
int LevelObject::setAnimation(int, float, bool, int, int) { return 0; }
int LevelObject::playSFX(int) { return 0; }
void LevelObject::setNextAnimation(int, int, bool, int, bool) {}
void LevelObject::setProperty(int, int) {}

namespace glitch {
namespace scene {
class ISceneNode;
} // namespace scene
} // namespace glitch

void LevelObjectUnsetupSceneNode(int, glitch::scene::ISceneNode*, int, void**) {}
