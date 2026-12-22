// Reconstructed from Miami retail assembly.
// Starts the zone's ambient loop (night or day sound chosen from the current
// time of day) unless one is already playing, the phone is too slow for
// ambience, or the main menu is up. When asked, it is also skipped while the
// player's busy state is set. Uncalled virtuals are placeholders.

namespace glitch {
namespace core {
template <class T> class vector3d;
} // namespace core
} // namespace glitch

class SoundManager {
public:
    static SoundManager* getInstance();
    int playEx(int sound, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int channel, bool ambient, float pitch, void (*callback)());

    char unknown0[636];
    bool forceAmbient; // +636
};

class DayTime {
public:
    static DayTime s_dayTime;
    float getTime() const;
};

struct PhonePerf {
    bool unknown0;
    bool unknown1;
    bool ambientSounds; // +2
};

extern PhonePerf gPhonePerf;
extern float gEnvZoneNightStart;
extern float gEnvZoneDayStart;

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class PlayerState {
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
    virtual bool isBusy(); // +268
};

class PlayerBase {
public:
    virtual void slot0();
};

class Player : public PlayerBase, public PlayerState {
public:
    static Player* s_player;

    char unknown8[1408];
    unsigned int flags; // +1416
};

class EnvZone {
public:
    void Activate(int channel, bool checkPlayer);

private:
    char unknown0[80];
    int daySound;     // +80
    int nightSound;   // +84
    int currentSound; // +88
    int soundHandle;  // +92
};

void EnvZone::Activate(int channel, bool checkPlayer)
{
    SoundManager* soundManager = SoundManager::getInstance();
    float time = DayTime::s_dayTime.getTime();
    int sound;
    if (time >= gEnvZoneNightStart || time < gEnvZoneDayStart)
        sound = nightSound;
    else
        sound = daySound;
    if (sound < 0 || soundHandle >= 0)
        return;
    currentSound = sound;
    if (!gPhonePerf.ambientSounds || StateMachine::s_isInMainMenu)
        return;
    if (__builtin_expect(checkPlayer, 0)) {
        Player* player = Player::s_player;
        if ((player->flags & 0x400) && player->isBusy())
            return;
        sound = currentSound;
    }
    soundManager->forceAmbient = true;
    int handle = soundManager->playEx(sound, 0, true, 1.0f, channel, true, 1.0f, 0);
    soundManager->forceAmbient = false;
    soundHandle = handle;
}
