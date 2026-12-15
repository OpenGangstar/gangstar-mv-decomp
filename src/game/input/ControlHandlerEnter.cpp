// Reconstructed from Miami retail assembly. Every control handler keeps the
// controlled Character* at +4; Player has a 4-byte primary base, so its
// Character subobject sits at +4. EvVirtualButton type: 1..3 are touch states
// (2 = released).

class LevelObject;

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int type;  // +8
};

class Character {
public:
    virtual ~Character();
    virtual void unknownCharacterSlot2();
    virtual void unknownCharacterSlot3();
    virtual void unknownCharacterSlot4();
    virtual void unknownCharacterSlot5();
    virtual void unknownCharacterSlot6();
    virtual void unknownCharacterSlot7();
    virtual void unknownCharacterSlot8();
    virtual void unknownCharacterSlot9();
    virtual void unknownCharacterSlot10();
    virtual void unknownCharacterSlot11();
    virtual void unknownCharacterSlot12();
    virtual void unknownCharacterSlot13();
    virtual void unknownCharacterSlot14();
    virtual void unknownCharacterSlot15();
    virtual void unknownCharacterSlot16();
    virtual void unknownCharacterSlot17();
    virtual void unknownCharacterSlot18();
    virtual void unknownCharacterSlot19();
    virtual void unknownCharacterSlot20();
    virtual void unknownCharacterSlot21();
    virtual void unknownCharacterSlot22();
    virtual void unknownCharacterSlot23();
    virtual void unknownCharacterSlot24();
    virtual void unknownCharacterSlot25();
    virtual void unknownCharacterSlot26();
    virtual void unknownCharacterSlot27();
    virtual void unknownCharacterSlot28();
    virtual void unknownCharacterSlot29();
    virtual void unknownCharacterSlot30();
    virtual void unknownCharacterSlot31();
    virtual void unknownCharacterSlot32();
    virtual void unknownCharacterSlot33();
    virtual void unknownCharacterSlot34();
    virtual void unknownCharacterSlot35();
    virtual void unknownCharacterSlot36();
    virtual void unknownCharacterSlot37();
    virtual void unknownCharacterSlot38();
    virtual void unknownCharacterSlot39();
    virtual void unknownCharacterSlot40();
    virtual void unknownCharacterSlot41();
    virtual void unknownCharacterSlot42();
    virtual void unknownCharacterSlot43();
    virtual void unknownCharacterSlot44();
    virtual void unknownCharacterSlot45();
    virtual void unknownCharacterSlot46();
    virtual void unknownCharacterSlot47();
    virtual void unknownCharacterSlot48();
    virtual void unknownCharacterSlot49();
    virtual void unknownCharacterSlot50();
    virtual void unknownCharacterSlot51();
    virtual void unknownCharacterSlot52();
    virtual void unknownCharacterSlot53();
    virtual void unknownCharacterSlot54();
    virtual void unknownCharacterSlot55();
    virtual void unknownCharacterSlot56();
    virtual void unknownCharacterSlot57();
    virtual void unknownCharacterSlot58();
    virtual void unknownCharacterSlot59();
    virtual void unknownCharacterSlot60();
    virtual void unknownCharacterSlot61();
    virtual void unknownCharacterSlot62();
    virtual void unknownCharacterSlot63();
    virtual void unknownCharacterSlot64();
    virtual void unknownCharacterSlot65();
    virtual void unknownCharacterSlot66();
    virtual void unknownCharacterSlot67();
    virtual void unknownCharacterSlot68();
    virtual void unknownCharacterSlot69();
    virtual void unknownCharacterSlot70();
    virtual void unknownCharacterSlot71();
    virtual void unknownCharacterSlot72();
    virtual void unknownCharacterSlot73();
    virtual void unknownCharacterSlot74();
    virtual void unknownCharacterSlot75();
    virtual void unknownCharacterSlot76();
    virtual void unknownCharacterSlot77();
    virtual void unknownCharacterSlot78();
    virtual void unknownCharacterSlot79();
    virtual void unknownCharacterSlot80();
    virtual void unknownCharacterSlot81();
    virtual void unknownCharacterSlot82();
    virtual void unknownCharacterSlot83();
    virtual void unknownCharacterSlot84();
    virtual void unknownCharacterSlot85();
    virtual void unknownCharacterSlot86();
    virtual void unknownCharacterSlot87();
    virtual void unknownCharacterSlot88();
    virtual void unknownCharacterSlot89();
    virtual void unknownCharacterSlot90();
    virtual void unknownCharacterSlot91();
    virtual void unknownCharacterSlot92();
    virtual void unknownCharacterSlot93();
    virtual void unknownCharacterSlot94();
    virtual void setStick(float x, float y);  // slot 95 (+380)

    bool isLocked() const;
    void aim(float x, float y);
};

class PlayerPrimaryBase {
public:
    virtual ~PlayerPrimaryBase();
    virtual void unknownPlayerSlot2();
    virtual void unknownPlayerSlot3();
    virtual void unknownPlayerSlot4();
    virtual void unknownPlayerSlot5();
    virtual void unknownPlayerSlot6();
    virtual void unknownPlayerSlot7();
    virtual void unknownPlayerSlot8();
    virtual void unknownPlayerSlot9();
    virtual void unknownPlayerSlot10();
    virtual void unknownPlayerSlot11();
    virtual void unknownPlayerSlot12();
    virtual void unknownPlayerSlot13();
    virtual void unknownPlayerSlot14();
    virtual void unknownPlayerSlot15();
    virtual void unknownPlayerSlot16();
    virtual void unknownPlayerSlot17();
    virtual void unknownPlayerSlot18();
    virtual void unknownPlayerSlot19();
    virtual void unknownPlayerSlot20();
    virtual void unknownPlayerSlot21();
    virtual void unknownPlayerSlot22();
    virtual void unknownPlayerSlot23();
    virtual void unknownPlayerSlot24();
    virtual void unknownPlayerSlot25();
    virtual void unknownPlayerSlot26();
    virtual void unknownPlayerSlot27();
    virtual void unknownPlayerSlot28();
    virtual void unknownPlayerSlot29();
    virtual void unknownPlayerSlot30();
    virtual void takeCover();  // slot 31 (+124)
};

class Player : public PlayerPrimaryBase, public Character {
public:
    void initDriving(bool changeCamera);

    unsigned char unobserved8[1630];
    bool sprintDisabled;  // +1638 (Character +1634)
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void enterMode(int mode, LevelObject* target, float blend, int flags);
};

class CControlManager {
public:
    unsigned char unobserved0[26];
    bool changeCamera;  // +26
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179e4];
    CControlManager* controlManager;  // +0x179e4
};

class DrivingControlHandler {
public:
    void enter(float blend);

    void* vtable;
    LevelObject* vehicle;  // +4
};

class FlyingControlHandler {
public:
    void enter(float blend);

    void* vtable;
    LevelObject* vehicle;  // +4
};

class OnFootControlHandler {
public:
    void handleStickReleased();

    void* vtable;
    Character* character;  // +4
};

class SniperControlHandler {
public:
    void handleStickReleased();
    void exit();
    void enter(float blend);

    void* vtable;
    Character* character;  // +4
};

void OnFootControlHandler::handleStickReleased()
{
    character->setStick(0.0f, 0.0f);
}

void SniperControlHandler::handleStickReleased()
{
    character->setStick(0.0f, 0.0f);
}

void SniperControlHandler::exit()
{
    if (character->isLocked())
        character->aim(0.0f, 0.0f);
}

void DrivingControlHandler::enter(float blend)
{
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(1, vehicle, blend, 0);
}

void FlyingControlHandler::enter(float blend)
{
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(2, vehicle, blend, 0);
}

void SniperControlHandler::enter(float blend)
{
    character->setStick(0.0f, 0.0f);
    if (Application::GetInstance()->controlManager->changeCamera)
        CameraManager::getInstance()->enterMode(4, reinterpret_cast<LevelObject*>(character), blend, 0);
}
