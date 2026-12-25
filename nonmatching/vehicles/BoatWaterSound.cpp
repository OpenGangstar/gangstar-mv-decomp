// Reconstructed from Miami retail assembly (Boat::_updateWaterSound).
// NONMATCHING: form 12, see "Round 42" in BoatWaterSound.md.
// Partial Miami ABI view; offsets follow the retail loads and stores.

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    T X;
    T Y;
    T Z;
};
}
}

template<class T>
inline const T& min_(const T& a, const T& b) { return a < b ? a : b; }
template<class T>
inline const T& max_(const T& a, const T& b) { return a < b ? b : a; }
template<class T>
inline T clamp(const T& value, const T& low, const T& high) { return min_(max_(value, low), high); }

class SoundManager
{
public:
    static SoundManager* getInstance();
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int fadeMs, bool, float pitch, void (*callback)());
    int play(int id, bool loop, int fadeMs, bool flag)
    {
        m_playing = true;
        const int handle = playEx(id, 0, loop, 1.0f, fadeMs, flag, 1.0f, 0);
        m_playing = false;
        return handle;
    }
    void stop(int id, int handle, float fadeMs);
    float getSfxVolume() const;
    void setVolume(int id, int handle, float volume);
    void setPitch(int id, int handle, float pitch);

    unsigned char m_pad0[0x27c];
    bool m_playing;                     // 0x27c
};

class PhysicAttributes
{
public:
    static int MATERIAL_TYPE_WATER;
};

struct PhysicShape
{
    unsigned char m_pad0[0x30];
    unsigned short* m_material;         // 0x30
};

class Character
{
public:
    virtual void characterVirtual();
};

class PlayerBase
{
public:
    virtual void playerBaseVirtual();
};

class Player : public PlayerBase, public Character
{
public:
    static Player* s_player;
};

class LevelObject
{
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
    virtual glitch::core::vector3d<float> getVelocity() const; // +0x5c

    unsigned char m_pad4[0x18 - 0x4];
    PhysicShape* m_shape;               // 0x18
};

class Vehicle : public LevelObject
{
public:
    unsigned char m_pad1c[0x280 - 0x1c];
    Character* m_driver;                // 0x280
    unsigned char m_pad284[0x3d4 - 0x284];
    float m_speed;                      // 0x3d4
};

class Boat : public Vehicle
{
public:
    // Declared first so this file does not own Boat's vtable.
    virtual ~Boat();
    void _updateWaterSound();
    // Inferred: the driver test as an inline helper with a return for each result.
    bool isDrivenByPlayer() const
    {
        if (m_driver == static_cast<Character*>(Player::s_player)) return true;
        return false;
    }

    unsigned char m_pad3d8[0x450 - 0x3d8];
    int m_waterSound;                   // 0x450
};

void Boat::_updateWaterSound()
{
    SoundManager* sound = SoundManager::getInstance();
    const unsigned short material = *m_shape->m_material;
    const int water = PhysicAttributes::MATERIAL_TYPE_WATER;
    const float verticalSpeed = getVelocity().Z;
    const float speed = m_speed;
    if (speed > 2.0f)
    {
        if (isDrivenByPlayer())
        {
            const bool sinking = material == water && verticalSpeed < 0.0f;
            if (sinking)
            {
                const float excess = speed - 2.0f;
                float volume = excess * 0.0625f;
                // Inferred: the flag is tested again below. It leaves no code.
                bool full = false;
                if (!(volume < 0.0f))
                {
                    if (!(volume < 1.0f)) full = true;
                }
                else volume = 0.0f;
                if (full) volume = 1.0f;
                float pitch;
                if (volume == 1.0f) pitch = 1.1f;
                else if (volume < 0.5f) pitch = excess * 0.3f * 0.125f + 0.7f;
                else pitch = (excess - 8.0f) * (1.1f - 1.0f) * 0.125f + 1.0f;
                if (m_waterSound == -1)
                    m_waterSound = SoundManager::getInstance()->play(1639, true, 0, true);
                sound->setVolume(1639, m_waterSound, volume * sound->getSfxVolume());
                sound->setPitch(1639, m_waterSound, pitch);
                return;
            }
        }
    }
    if (m_waterSound != -1)
    {
        sound->stop(1639, m_waterSound, 0.0f);
        m_waterSound = -1;
    }
}
