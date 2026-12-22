// Reconstructed from Miami retail assembly.
// SaveGame mini-save (mission checkpoint).
// - MiniSaveSave records the player's position and rotation, the script
//   and mission with their current states, and marks the save valid.
// - MiniSaveLoad, when a save is valid, freezes running scripts, returns
//   the player to the world at the saved transform, restarts the mission
//   silently in the saved state (clearing the mission fields +0x18 and
//   +0x7c), restores the script state and runs the script.
// Player's Character base is at +4; its slot numbers come from the retail
// call offsets. Both are non-static members (the arguments arrive in r1
// and r2), and the transform copies are member-wise (Irrlicht-style
// operator=). Member names are placeholders.

namespace glitch { namespace core {
template <class T>
class vector3d {
public:
    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T X;
    T Y;
    T Z;
};

class quaternion {
public:
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    float X;
    float Y;
    float Z;
    float W;
};
} }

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
    virtual glitch::core::vector3d<float> getPosition();
    virtual const glitch::core::quaternion& getRotation();
    virtual void slot25();
    virtual void slot26();
    virtual void setPosition(const glitch::core::vector3d<float>& position);
    virtual void slot28();
    virtual void setRotation(const glitch::core::quaternion& rotation);
    void reparentToWorld();
};

class PlayerBase {
public:
    virtual ~PlayerBase();
};

class Player : public PlayerBase, public Character {
public:
    enum eContext { CONTEXT_ANY = -1, CONTEXT_LAST = 0x7fffffff };
    static Player* s_player;
};

class Script {
public:
    void run();
    unsigned char unknown0[8];
    int state;   // +8
};

class Mission {
public:
    void startSilent(int state);
    int unknown0;
    int state;          // +4
    unsigned char unknown8[16];
    int unknown24;      // +0x18
    unsigned char unknown28[96];
    int unknown124;     // +0x7c
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void freezeRunningScripts(const Script* except, Player::eContext context, int value);
};

struct MiniSave {
    glitch::core::vector3d<float> position;   // +0
    glitch::core::quaternion rotation;        // +12
    Script* script;                           // +28
    int scriptState;                          // +32
    Mission* mission;                         // +36
    int missionState;                         // +40
    bool valid;                               // +44
};

extern MiniSave minisave;

class SaveGame {
public:
    void MiniSaveSave(Script* script, Mission* mission);
    bool MiniSaveLoad();
};

void SaveGame::MiniSaveSave(Script* script, Mission* mission)
{
    minisave.position = Player::s_player->getPosition();
    minisave.rotation = Player::s_player->getRotation();
    minisave.script = script;
    minisave.scriptState = script->state;
    minisave.mission = mission;
    minisave.missionState = mission->state;
    minisave.valid = true;
}

bool SaveGame::MiniSaveLoad()
{
    if (!minisave.valid)
        return false;
    ScriptManager::getInstance()->freezeRunningScripts(0, static_cast<Player::eContext>(-1), -1);
    Player::s_player->reparentToWorld();
    Player::s_player->setPosition(minisave.position);
    Player::s_player->setRotation(minisave.rotation);
    minisave.mission->state = minisave.missionState;
    minisave.mission->unknown24 = minisave.mission->unknown124 = -1;
    minisave.mission->startSilent(minisave.missionState);
    minisave.script->state = minisave.scriptState;
    minisave.script->run();
    return minisave.valid;
}
