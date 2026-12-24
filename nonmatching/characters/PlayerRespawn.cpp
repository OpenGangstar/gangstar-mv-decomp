// Player::Respawn: reset the player and place it at the nearest spawn point.
// Reconstructed from Miami retail assembly.
// Nonmatching candidate; see the .md file next to this source.
// Partial Miami ABI view only; slot and field names are provisional.

class Character;
class Behavior;

struct vector3df {
    vector3df() : X(0), Y(0), Z(0) {}
    vector3df(float x, float y, float z) : X(x), Y(y), Z(z) {}
    vector3df(const vector3df& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3df operator-(const vector3df& other) const { return vector3df(X - other.X, Y - other.Y, Z - other.Z); }
    float getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    float getDistanceFromSQ(const vector3df& other) const { return (*this - other).getLengthSQ(); }

    float X;
    float Y;
    float Z;
};

class AIController {
public:
    void setBehavior(const Behavior* behavior);
};

class AnimationManager {
public:
    struct Clip;
};

class BehaviorManager {
public:
    static const Behavior* PLAYER;
};

class Weapon {
public:
    void show();
};

#define UNOBSERVED_SLOT(n) virtual void unobservedSlot##n();

class LevelObject {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    virtual vector3df GetPosition() const;     // +92

    int GetMetatype();

    unsigned char unknown4[8];
    LevelObject* next;                  // +12
    unsigned char unknown16[12];
    int active;                         // +28
};

class ISceneNode {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3)
    UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5) UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7)
    UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    virtual void setVisible(bool visible);  // +72
};

class Character {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8) UNOBSERVED_SLOT(9) UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11)
    UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15) UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    UNOBSERVED_SLOT(18) UNOBSERVED_SLOT(19) UNOBSERVED_SLOT(20) UNOBSERVED_SLOT(21) UNOBSERVED_SLOT(22)
    virtual vector3df GetPosition() const;     // +92
    UNOBSERVED_SLOT(24) UNOBSERVED_SLOT(25) UNOBSERVED_SLOT(26) UNOBSERVED_SLOT(27) UNOBSERVED_SLOT(28) UNOBSERVED_SLOT(29)
    UNOBSERVED_SLOT(30) UNOBSERVED_SLOT(31)
    virtual int getMaxHealth() const;          // +128
    UNOBSERVED_SLOT(33) UNOBSERVED_SLOT(34) UNOBSERVED_SLOT(35) UNOBSERVED_SLOT(36) UNOBSERVED_SLOT(37) UNOBSERVED_SLOT(38)
    UNOBSERVED_SLOT(39) UNOBSERVED_SLOT(40) UNOBSERVED_SLOT(41) UNOBSERVED_SLOT(42) UNOBSERVED_SLOT(43) UNOBSERVED_SLOT(44)
    UNOBSERVED_SLOT(45) UNOBSERVED_SLOT(46) UNOBSERVED_SLOT(47) UNOBSERVED_SLOT(48) UNOBSERVED_SLOT(49) UNOBSERVED_SLOT(50)
    UNOBSERVED_SLOT(51) UNOBSERVED_SLOT(52) UNOBSERVED_SLOT(53) UNOBSERVED_SLOT(54) UNOBSERVED_SLOT(55) UNOBSERVED_SLOT(56)
    UNOBSERVED_SLOT(57) UNOBSERVED_SLOT(58) UNOBSERVED_SLOT(59) UNOBSERVED_SLOT(60) UNOBSERVED_SLOT(61) UNOBSERVED_SLOT(62)
    UNOBSERVED_SLOT(63) UNOBSERVED_SLOT(64) UNOBSERVED_SLOT(65) UNOBSERVED_SLOT(66) UNOBSERVED_SLOT(67) UNOBSERVED_SLOT(68)
    UNOBSERVED_SLOT(69) UNOBSERVED_SLOT(70) UNOBSERVED_SLOT(71) UNOBSERVED_SLOT(72) UNOBSERVED_SLOT(73) UNOBSERVED_SLOT(74)
    UNOBSERVED_SLOT(75) UNOBSERVED_SLOT(76) UNOBSERVED_SLOT(77) UNOBSERVED_SLOT(78) UNOBSERVED_SLOT(79) UNOBSERVED_SLOT(80)
    UNOBSERVED_SLOT(81) UNOBSERVED_SLOT(82) UNOBSERVED_SLOT(83) UNOBSERVED_SLOT(84) UNOBSERVED_SLOT(85) UNOBSERVED_SLOT(86)
    UNOBSERVED_SLOT(87) UNOBSERVED_SLOT(88) UNOBSERVED_SLOT(89) UNOBSERVED_SLOT(90)
    virtual AIController* getAIController();   // +364
    UNOBSERVED_SLOT(92) UNOBSERVED_SLOT(93) UNOBSERVED_SLOT(94) UNOBSERVED_SLOT(95) UNOBSERVED_SLOT(96) UNOBSERVED_SLOT(97)
    virtual bool setAnimation2(int id, float speed, bool loop, int layer, int blendTime,
        bool (*callback)(Character*, AnimationManager::Clip)); // +392

    void init();
    void reparentToWorld();
};

class PlayerPrimary {
public:
    UNOBSERVED_SLOT(0) UNOBSERVED_SLOT(1) UNOBSERVED_SLOT(2) UNOBSERVED_SLOT(3) UNOBSERVED_SLOT(4) UNOBSERVED_SLOT(5)
    UNOBSERVED_SLOT(6) UNOBSERVED_SLOT(7) UNOBSERVED_SLOT(8)
    virtual void setStealing(bool stealing);   // +36
    UNOBSERVED_SLOT(10) UNOBSERVED_SLOT(11) UNOBSERVED_SLOT(12) UNOBSERVED_SLOT(13) UNOBSERVED_SLOT(14) UNOBSERVED_SLOT(15)
    UNOBSERVED_SLOT(16) UNOBSERVED_SLOT(17)
    virtual Weapon* getCurrentWeapon();        // +72
    UNOBSERVED_SLOT(19)
    virtual void setSpawnPoint(LevelObject* point); // +80
};

#undef UNOBSERVED_SLOT

class Vehicle {
public:
    void setDriver(Character* driver);
};

class Player : public PlayerPrimary, public Character {
public:
    Character* character() { return this; }

    void Respawn();
    void _SetTarget(LevelObject* target, bool lock);
    void ResetPlayerTest(bool enable);
    void clearPhotoTargets();

    unsigned char unknown8[0x481 - 8];
    bool active;                        // +0x481
    unsigned char unknown482[0x4c8 - 0x482];
    ISceneNode* marker;                 // +0x4c8
    unsigned char unknown4cc[0x55c - 0x4cc];
    Vehicle* vehicle;                   // +0x55c
    unsigned char unknown560[0x57c - 0x560];
    int health;                         // +0x57c
    unsigned char unknown580[0x588 - 0x580];
    int unknown588;                     // +0x588
    unsigned char unknown58c[0x5aa - 0x58c];
    bool unknown5aa;                    // +0x5aa
    unsigned char unknown5ab[0x6e4 - 0x5ab];
    int unknown6e4;                     // +0x6e4
    unsigned char unknown6e8[0x708 - 0x6e8];
    int unknown708;                     // +0x708
    unsigned char unknown70c[0x749 - 0x70c];
    bool unknown749;                    // +0x749
    unsigned char unknown74a[0x750 - 0x74a];
    bool unknown750;                    // +0x750
};

class GameObjectList {
public:
    LevelObject* GetFirst() const;
};

class GameObjectManager {
public:
    GameObjectList* getObjectList(int list);

    static GameObjectManager* s_gom;
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();
    void forceWantedLevel(int level);
};

class CControlManager {
public:
    void exitVehicle(bool immediate);
    void exitSniping(bool immediate, bool restore);
    void unlock();
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown0[0x179e4];
    CControlManager* controlManager;    // +0x179e4
};

struct Minimap {
    unsigned char unknown0[100];
    Character* focus;                   // +100
};

class CHudManager {
public:
    void activateScreen();
    bool isInDriveHud() const;
    bool isInFlyHud() const;
    bool isInSniperHud() const;
    bool isInCameraHud() const;

    unsigned char unknown0[156];
    Minimap* minimap;                   // +156

    static CHudManager* s_hudManager;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr* Get();
    void StartAmbientSound();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void stopRadio();
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void updateUpVector(float angle);
};

void Player::Respawn()
{
    character()->init();
    character()->getAIController()->setBehavior(BehaviorManager::PLAYER);
    character()->setAnimation2(83, 1.0f, false, 6, 125, 0);
    character()->setAnimation2(91, 1.0f, false, 0, 0, 0);
    unknown6e4 = -1;
    CControlManager* controls = Application::GetInstance()->controlManager;
    unknown588 = 0;
    if (!unknown749)
        unknown750 = unknown749;
    else
        unknown750 = false;
    _SetTarget(0, false);
    unknown5aa = false;
    WantedLevelManager::getInstance()->forceWantedLevel(0);
    health = character()->getMaxHealth();
    character()->reparentToWorld();
    if (vehicle) {
        controls->exitVehicle(true);
        if (Minimap* minimap = CHudManager::s_hudManager->minimap)
            minimap->focus = character();
        vehicle->setDriver(0);
        setStealing(false);
        unknown708 = 0;
        ResetPlayerTest(false);
        EnvZoneMgr::Get()->StartAmbientSound();
    }
    SoundManager::getInstance()->stopRadio();

    LevelObject* nearest = 0;
    float nearestDistance = -1.0f;
    for (LevelObject* object = GameObjectManager::s_gom->getObjectList(2)->GetFirst();
         object ? object->active : 0; object = object->next) {
        if (object->GetMetatype() == 183) {
            const float distance = character()->GetPosition().getDistanceFromSQ(object->GetPosition());
            if (!nearest || distance < nearestDistance) {
                nearestDistance = distance;
                nearest = object;
            }
        }
    }
    if (nearest)
        setSpawnPoint(nearest);

    getCurrentWeapon()->show();
    controls->unlock();
    clearPhotoTargets();
    active = true;
    if (marker)
        marker->setVisible(false);
    CHudManager* hud = CHudManager::s_hudManager;
    hud->activateScreen();
    CameraManager::getInstance()->updateUpVector(0.0f);
    if (hud->isInDriveHud() || hud->isInFlyHud())
        Application::GetInstance()->controlManager->exitVehicle(false);
    else if (hud->isInSniperHud() || hud->isInCameraHud())
        Application::GetInstance()->controlManager->exitSniping(false, true);
}
