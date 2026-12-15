// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp (rent, tagForKill, playSiren, stopSiren,
// Stop). See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view. Offsets, sound ids and constants follow the Miami
// retail assembly; Miami uses sound 115, a 2000 ms fade and CHudManager for
// the minimap.

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    T X;
    T Y;
    T Z;
};
} }

struct b2Vec2 {
    float x;
    float y;
};

class b2Body {
public:
    unsigned char unknown[0x40];
    b2Vec2 linearVelocity;  // +0x40
    float angularVelocity;  // +0x48
};

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int id, const glitch::core::vector3d<float>* position, bool, float volume,
               int fadeMs, bool, float pitch, void (*callback)());
    bool isSoundPlaying(int id, int channel);
    void stop(int id, int channel, float fadeMs);

    unsigned char unknown[0x27c];
    bool unknown27c; // +0x27c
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

    bool isEnabled() const;
    void Stop();
    void showHighlight(int highlight);

    unsigned short unknown4; // +0x4
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject* object, bool visible, bool);
};

class Vehicle : public LevelObject {
public:
    void rent(bool rented);
    void tagForKill(bool tagged);
    void playSiren();
    void stopSiren();
    void Stop();

private:
    void _adjustEnginePitch(unsigned int);

    unsigned char unknown6[0x134 - 6];
    float unknown134;                // +0x134
    float unknown138;                // +0x138
    float unknown13c;                // +0x13c
    unsigned char unknown140[0x180 - 0x140];
    unsigned int flags180;           // +0x180
    unsigned char unknown184[0x250 - 0x184];
    b2Body* collisionBody;           // +0x250
    unsigned char unknown254[0x3ac - 0x254];
    int sirenChannel;                // +0x3ac
    unsigned char unknown3b0[0x3dc - 0x3b0];
    float unknown3dc;                // +0x3dc
    float unknown3e0;                // +0x3e0
};

void Vehicle::rent(bool rented)
{
    int highlight;
    if (!rented) {
        flags180 &= ~0x10000u;
        highlight = -1;
    } else {
        flags180 |= 0x10000u;
        highlight = 1;
    }
    showHighlight(highlight);
    CHudManager::displayOnMinimap(this, rented, true);
}

void Vehicle::tagForKill(bool tagged)
{
    const unsigned int killTarget = 1u << 25;
    if (tagged) {
        flags180 |= killTarget;
        unknown4 |= 4u;
        showHighlight(0);
        CHudManager::displayOnMinimap(this, true, true);
    } else {
        flags180 &= ~killTarget;
        showHighlight(-1);
        CHudManager::displayOnMinimap(this, false, true);
    }
}

void Vehicle::stopSiren()
{
    if (SoundManager::getInstance()->isSoundPlaying(115, sirenChannel))
        SoundManager::getInstance()->stop(115, sirenChannel, 2000.0f);
    sirenChannel = -1;
    flags180 &= ~(1u << 27);
}

void Vehicle::Stop()
{
    if (!isEnabled())
        return;

    LevelObject::Stop();
    flags180 &= ~7u;
    unknown134 = 0.0f;
    unknown138 = 0.0f;
    unknown13c = 0.0f;
    b2Body* body = collisionBody;
    body->linearVelocity.y = 0.0f;
    body->linearVelocity.x = 0.0f;
    collisionBody->angularVelocity = 0.0f;
    _adjustEnginePitch(0);
    unknown3dc = 0.0f;
    unknown3e0 = 0.0f;
}

void Vehicle::playSiren()
{
    SoundManager* sound = SoundManager::getInstance();
    glitch::core::vector3d<float> position = getPosition();
    sound->unknown27c = true;
    const int channel = sound->playEx(115, &position, true, 1.0f, 2000, true, 1.0f, 0);
    sound->unknown27c = false;
    sirenChannel = channel;
}
