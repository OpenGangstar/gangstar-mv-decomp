// Player::switchContext: swap the player's scene node and physics for a new context.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only; slot and field names are provisional.

class Character;
class Script;

void* CustomAlloc(unsigned int size, const char* file, int line, int kind);

inline void* operator new(unsigned int size, const char* file, int line, int kind)
{
    return CustomAlloc(size, file, line, kind);
}

#define PLAYER_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Player.cpp"

struct vector3df {
    vector3df() : X(0), Y(0), Z(0) {}
    vector3df& operator=(const vector3df& other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }

    float X;
    float Y;
    float Z;
};

struct quaternion {
    quaternion() : X(0), Y(0), Z(0), W(1.0f) {}
    quaternion& operator=(const quaternion& other) { X = other.X; Y = other.Y; Z = other.Z; W = other.W; return *this; }

    float X;
    float Y;
    float Z;
    float W;
};

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

namespace glitch {
namespace scene {
class ISceneNode {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    virtual void addChild(ISceneNode* child);                    // +92
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29)
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35)
    UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37)
    virtual const quaternion& getRotation() const;               // +152
    virtual void setRotation(const quaternion& rotation);         // +156
    virtual const vector3df& getRelativePosition() const;        // +160
    virtual void setPosition(const vector3df& position);         // +164
};
}
}

using glitch::scene::ISceneNode;

class AnimationManager {
public:
    struct Clip;
};

namespace CharacterAnimator {
struct AnimationInfo {
    int unknown[7];
};
}

class LevelObject {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22) UNOBSERVED_SLOT(23)
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29)
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31) UNOBSERVED_SLOT(32) UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35)
    UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38) UNOBSERVED_SLOT(39) UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41)
    UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43) UNOBSERVED_SLOT(44) UNOBSERVED_SLOT(45) UNOBSERVED_SLOT(46) UNOBSERVED_SLOT(47)
    UNOBSERVED_SLOT(48) UNOBSERVED_SLOT(49) UNOBSERVED_SLOT(50) UNOBSERVED_SLOT(51) UNOBSERVED_SLOT(52) UNOBSERVED_SLOT(53)
    UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55) UNOBSERVED_SLOT(56) UNOBSERVED_SLOT(57) UNOBSERVED_SLOT(58) UNOBSERVED_SLOT(59)
    UNOBSERVED_SLOT(60) UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62) UNOBSERVED_SLOT(63) UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65)
    UNOBSERVED_SLOT(66) UNOBSERVED_SLOT(67) UNOBSERVED_SLOT(68) UNOBSERVED_SLOT(69) UNOBSERVED_SLOT(70) UNOBSERVED_SLOT(71)
    UNOBSERVED_SLOT(72) UNOBSERVED_SLOT(73) UNOBSERVED_SLOT(74) UNOBSERVED_SLOT(75) UNOBSERVED_SLOT(76) UNOBSERVED_SLOT(77)
    UNOBSERVED_SLOT(78) UNOBSERVED_SLOT(79) UNOBSERVED_SLOT(80) UNOBSERVED_SLOT(81) UNOBSERVED_SLOT(82) UNOBSERVED_SLOT(83)
    UNOBSERVED_SLOT(84) UNOBSERVED_SLOT(85) UNOBSERVED_SLOT(86) UNOBSERVED_SLOT(87) UNOBSERVED_SLOT(88) UNOBSERVED_SLOT(89)
    UNOBSERVED_SLOT(90) UNOBSERVED_SLOT(91) UNOBSERVED_SLOT(92) UNOBSERVED_SLOT(93) UNOBSERVED_SLOT(94) UNOBSERVED_SLOT(95)
    UNOBSERVED_SLOT(96) UNOBSERVED_SLOT(97)
    virtual bool setAnimation2(int id, float speed, bool loop, int layer, int blendTime,
        bool (*callback)(Character*, AnimationManager::Clip)); // +392

    unsigned char unknown4[12];
    ISceneNode* sceneNode;              // +16
};

class Character : public LevelObject {
public:
    void bindAnimation(CharacterAnimator::AnimationInfo& info, ISceneNode* node, bool reset);
    void resetCollisions();

    unsigned char unknown20[744 - 20];
    CharacterAnimator::AnimationInfo animationInfo; // +744
};

class PlayerPrimary {
public:
    virtual void unobservedSlot0();
};

#undef UNOBSERVED_SLOT

class Box2DUserInfo {
public:
    Box2DUserInfo(LevelObject* owner, float a, float b, float c, float d, bool sensor, void* data,
        float e, float f);

    unsigned char unknown0[36];
};

struct PhysicBody {
    unsigned char unknown0[144];
    Box2DUserInfo* userInfo;            // +144
};

class Player : public PlayerPrimary, public Character {
public:
    enum eContext { CONTEXT_NONE = -1, CONTEXT_DEFAULT, CONTEXT_INTERIOR, CONTEXT_FORCE_INT = 0x7fffffff };

    Character* character() { return this; }
    void switchContext(eContext context, bool save);

    unsigned char unknown776[0x554 - 0x308];
    PhysicBody* physics;                // +0x554
    unsigned char unknown558[0x754 - 0x558];
    eContext currentContext;            // +0x754
    ISceneNode* contextNodes[2];        // +0x758
    CharacterAnimator::AnimationInfo contextAnimations[2]; // +0x760
};

class Mission {
public:
    int getState() const;
};

class StoryManager {
public:
    static StoryManager* getInstance();

    int unknown0;
    Mission* mission;                   // +4
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    void freezeRunningScripts(const Script* script, Player::eContext context, int id);
    void unlockFrozenScripts();
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void resetWantedLevel();
};

struct SceneManager {
    int unknown0;
    ISceneNode* root;                   // +4
};

struct DeviceContext {
    unsigned char unknown0[28];
    SceneManager* sceneManager;         // +28
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179bc];
    DeviceContext* device;              // +0x179bc
};

class CHudManager {
public:
    void showCash(bool show);

    static CHudManager* s_hudManager;
};

class GS3DStuff {
public:
    static void* getSkyBoxTexture();
};

class Map {
public:
    enum eMapType { MAP_CITY, MAP_INTERIOR, MAP_FORCE_INT = 0x7fffffff };

    static Map* getInstance();
    void setMap(eMapType type);
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* file);

private:
    int unknown0;
    int unknown4;
};

void Player::switchContext(eContext context, bool save)
{
    const eContext previous = currentContext;
    if (previous == context)
        return;

    if (StoryManager::getInstance()->mission->getState() != 4) {
        ScriptManager::getInstance()->freezeRunningScripts(0, currentContext, -1);
        currentContext = context;
        ScriptManager::getInstance()->unlockFrozenScripts();
    }
    currentContext = context;

    Application* application = Application::GetInstance();
    vector3df position;
    quaternion rotation;
    if (sceneNode) {
        position = sceneNode->getRelativePosition();
        rotation = sceneNode->getRotation();
    }
    WantedLevelManager::getInstance()->resetWantedLevel();

    if (ISceneNode* node = contextNodes[currentContext]) {
        sceneNode = node;
        animationInfo = contextAnimations[currentContext];
    } else {
        contextNodes[currentContext] = sceneNode;
        character()->bindAnimation(animationInfo, 0, true);
        contextAnimations[currentContext] = animationInfo;
        application->device->sceneManager->root->addChild(sceneNode);
    }
    sceneNode->setRotation(rotation);
    sceneNode->setPosition(position);

    if (physics->userInfo)
        delete physics->userInfo;
    PhysicBody* body = physics;
    body->userInfo = new (PLAYER_FILE, 1418, 0)
        Box2DUserInfo(character(), 0.0f, 0.0f, 0.0f, 0.0f, false, (void*)-1, 0.0f, 0.0f);
    character()->setAnimation2(83, 1.0f, false, 6, 125, 0);
    character()->resetCollisions();
    CHudManager::s_hudManager->showCash(currentContext == CONTEXT_DEFAULT);
    if (currentContext != CONTEXT_INTERIOR)
        GS3DStuff::getSkyBoxTexture();
    Map::getInstance()->setMap(static_cast<Map::eMapType>(currentContext == CONTEXT_INTERIOR));
    if (save && previous != CONTEXT_NONE) {
        SaveGame saveGame;
        saveGame.SampleAndSave(SaveGame::GetDefaultFilename());
    }
}
