// Reconstructed from Miami retail assembly (Helicopter::startDriving).
// Starts the rotor sound (cross-fading from a pending start sound) and shows
// the helicopter tutorial once, outside cinematics, when the story allows it.

class LevelObject
{
public:
    void showHighlight(int color);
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

class CHudManager
{
public:
    static void displayOnMinimap(LevelObject* object, bool show, bool force);
};

class TrailMgr
{
public:
    void SetSegmentWidth(float width);
};

class GS3DStuff
{
public:
    static TrailMgr* GetTrailMgr();
};

class StoryManager
{
public:
    static StoryManager* getInstance();

    unsigned int m_flags;
};

class ScriptManager
{
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class MenuManager
{
public:
    static MenuManager* getInstance();
    void setTutorialIds(int title, int text);
    int getDepth() const;
    void popAll(bool animate);
    void showTutorial();
};

namespace glitch {
namespace core {
template<class T>
class vector3d;
}
}
class SoundManager
{
public:
    static SoundManager* getInstance();
    int playEx(int id, const glitch::core::vector3d<float>* position, bool loop, float volume,
               int fadeMs, bool, float pitch, void (*callback)());
    void stop(int id, int handle, float fadeMs);

    unsigned char m_pad0[0x27c];
    bool m_playing;                     // 0x27c
};
// SoundManager::play(int, bool, int, bool) with its last argument fixed to
// true (GCC IPA clone, local in retail).
int SoundManager_play_restricted(SoundManager* manager, int sound, bool loop, int fadeTime)
    __asm__("_ZN12SoundManager4playEibib.clone.1");

class Vehicle : public LevelObject
{
public:
    void startDriving();
};
class Helicopter : public Vehicle
{
public:
    static bool s_helicopterTutorial;
    void startDriving();

    unsigned char m_pad0[0x440];
    int m_engineStarted;                // 0x440
    char m_pad444[0x448 - 0x444];
    int m_rotorSound;                   // 0x448
    int m_startSound;                   // 0x44c
};

void Helicopter::startDriving()
{
    m_engineStarted = 1;
    if (m_startSound != -1)
    {
        SoundManager::getInstance()->stop(1736, m_startSound, 500.0f);
        m_startSound = -1;
        m_rotorSound = SoundManager_play_restricted(SoundManager::getInstance(), 1735, false, 500);
    }
    else if (m_rotorSound == -1)
    {
        m_rotorSound = SoundManager_play_restricted(SoundManager::getInstance(), 1735, false, 0);
    }
    if ((StoryManager::getInstance()->m_flags & 1) && !s_helicopterTutorial
        && !ScriptManager::getInstance()->isInCinematic())
    {
        s_helicopterTutorial = true;
        MenuManager::getInstance()->setTutorialIds(0x3081, 0x3082);
        if (MenuManager::getInstance()->getDepth() > 0)
            MenuManager::getInstance()->popAll(false);
        MenuManager::getInstance()->showTutorial();
    }
    Vehicle::startDriving();
}
