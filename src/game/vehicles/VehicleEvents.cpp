// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (clearOnAlert, playHorn, resetCollisions,
// enable, onDoorClosed). See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Miami bodies differ from WCH where the retail
// assembly shows it (horn is delegated to an object at +0x280, the door
// sound is a positional fireAndForget).

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    T X;
    T Y;
    T Z;
};
} }

namespace glitch { namespace scene {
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
    virtual void setVisible(bool visible); // +0x48
};
} }

struct b2FilterData {
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

struct b2Shape {
    unsigned char unknown[8];
    b2Shape* next;           // +0x08
    unsigned char unknown0c[0x22 - 0x0c];
    b2FilterData filter;     // +0x22
};

class b2Body {
public:
    unsigned char unknown[0x64];
    b2Shape* shapeList;      // +0x64
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void fireAndForget(int id, const glitch::core::vector3d<float>* position, bool, int);
};

// Object at Vehicle+0x280; only the horn dispatch at +0xcc is observed.
class VehicleHorn {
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
    virtual void play(int); // +0xcc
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
    virtual glitch::core::vector3d<float> getPosition() const; // +0x5c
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
    virtual void init(); // +0xb0

    // Retail callers test the full 32-bit result; the original type is unknown.
    int isEnabled() const;
    void enable();

    unsigned short unknown4; // +0x4
};

class Vehicle : public LevelObject {
public:
    void clearOnAlert();
    void playHorn();
    void resetCollisions();
    void enable();
    void onDoorClosed();

private:
    void stopSiren();
    void repair(bool);
    bool isDoorClosed(bool left) const;
    void toggleInterior(bool);
    void enableSkinning(bool);

    unsigned char unknown6[0x6c - 6];
    bool unknown6c;                       // +0x6c
    unsigned char unknown6d[0x74 - 0x6d];
    int aiTarget;                         // +0x74
    unsigned char unknown78[0x180 - 0x78];
    unsigned int flags180;                // +0x180
    unsigned char unknown184[0x21c - 0x184];
    bool hasBeenStolen;                   // +0x21c
    unsigned char unknown21d[0x250 - 0x21d];
    b2Body* collisionBody;                // +0x250
    unsigned char unknown254[0x270 - 0x254];
    glitch::scene::ISceneNode* enabledSceneNode; // +0x270
    unsigned char unknown274[0x280 - 0x274];
    VehicleHorn* horn;                    // +0x280
    unsigned char unknown284[0x2ac - 0x284];
    bool hornPlaying;                     // +0x2ac
    unsigned char unknown2ad[0x388 - 0x2ad];
    int doorSoundSuppression;             // +0x388
    unsigned char unknown38c[0x3ee - 0x38c];
    b2FilterData collisionFilter;         // +0x3ee
};

void Vehicle::clearOnAlert()
{
    stopSiren();
    aiTarget = 0;
    flags180 &= ~0x47000u;
}

void Vehicle::playHorn()
{
    horn->play(0);
    hornPlaying = true;
}

void Vehicle::resetCollisions()
{
    if (isEnabled()) {
        for (b2Shape* shape = collisionBody->shapeList; shape; shape = shape->next)
            shape->filter = collisionFilter;
    }
}

void Vehicle::enable()
{
    const int wasEnabled = isEnabled();
    LevelObject::enable();
    flags180 &= ~(1u << 28);
    if (!wasEnabled) {
        init();
        if (enabledSceneNode)
            enabledSceneNode->setVisible(true);
        unknown4 |= 4u;
    }
    repair(false);
    hasBeenStolen = false;
}

void Vehicle::onDoorClosed()
{
    if (isDoorClosed(false) && isDoorClosed(true)) {
        toggleInterior(false);
        enableSkinning(false);
    }

    if (doorSoundSuppression == 0 && unknown6c) {
        SoundManager* sound = SoundManager::getInstance();
        glitch::core::vector3d<float> position = getPosition();
        sound->fireAndForget(284, &position, false, 0);
    } else {
        --doorSoundSuppression;
    }
}
