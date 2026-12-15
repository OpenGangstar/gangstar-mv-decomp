// Reconstructed from Miami retail assembly. Every control handler keeps the
// controlled Character* at +4; Player has a 4-byte primary base, so its
// Character subobject sits at +4. EvVirtualButton type: 1..3 are touch states
// (2 = released). Branch layouts follow the retail source form: plain `if`
// for MiniSave/TakeCover, `switch` for ExitSight.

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

    unsigned char unobserved4[1634];
    bool sprintDisabled;  // +1638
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
};

class GSMinisave;
class GSInGameMenu {
public:
    static void switchFadein(bool fadein);
};

class StateMachine {
public:
    static StateMachine* getInstance();
    template <class T>
    T* pushState();
};

class SoundManager {
public:
    static SoundManager* getInstance();
    void pauseAllSounds();
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void updateUpVector(float angle);
};

class CControlManager {
public:
    void exitSniping(bool restoreCamera, bool force);
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unobserved0[0x179e4];
    CControlManager* controlManager;  // +0x179e4
};

struct Vehicle {
    unsigned char unobserved0[996];
    float tilt;  // +996
};

class DrivingControlHandler {
public:
    void handleMiniSaveButton(const EvVirtualButton* event);
    void handleMiniMapButton(const EvVirtualButton* event);
    void disableAccelerometer();

    void* vtable;
    Vehicle* vehicle;     // +4
    bool accelerometer;   // +8
};

class FlyingControlHandler {
public:
    void handleMiniMapButton(const EvVirtualButton* event);
    void disableAccelerometer();

    void* vtable;
    Vehicle* vehicle;     // +4
    bool accelerometer;   // +8
};

class OnFootControlHandler {
public:
    void handleMiniSaveButton(const EvVirtualButton* event);
    void handleTakeCoverButton(const EvVirtualButton* event);
    void handleSprintButton(const EvVirtualButton* event);
    void handleEnterCarButton(const EvVirtualButton* event);

    void* vtable;
    Character* character;  // +4
};

class SniperControlHandler {
public:
    void handleTakeCoverButton(const EvVirtualButton* event);
    void handleExitSight(const EvVirtualButton* event);

    void* vtable;
    Character* character;  // +4
};

void DrivingControlHandler::handleMiniSaveButton(const EvVirtualButton* event)
{
    if (event->type == 2)
        StateMachine::getInstance()->pushState<GSMinisave>();
}

void DrivingControlHandler::disableAccelerometer()
{
    accelerometer = false;
    if (vehicle)
        vehicle->tilt = 0.0f;
    CameraManager::getInstance()->updateUpVector(0.0f);
}

void FlyingControlHandler::disableAccelerometer()
{
    accelerometer = false;
    if (vehicle)
        vehicle->tilt = 0.0f;
    CameraManager::getInstance()->updateUpVector(0.0f);
}

void OnFootControlHandler::handleMiniSaveButton(const EvVirtualButton* event)
{
    if (event->type == 2)
        StateMachine::getInstance()->pushState<GSMinisave>();
}

void OnFootControlHandler::handleTakeCoverButton(const EvVirtualButton* event)
{
    if (event->type == 2)
        static_cast<Player*>(character)->takeCover();
}

void OnFootControlHandler::handleSprintButton(const EvVirtualButton* event)
{
    if (event->type != 2 && event->type != 3)
        character->sprintDisabled = true;
    else
        character->sprintDisabled = false;
}

void OnFootControlHandler::handleEnterCarButton(const EvVirtualButton* event)
{
    if (event->type == 1 || event->type == 2 || event->type == 3)
        return;
    static_cast<Player*>(character)->initDriving(true);
}

void SniperControlHandler::handleTakeCoverButton(const EvVirtualButton* event)
{
    if (event->type == 2)
        static_cast<Player*>(character)->takeCover();
}

void SniperControlHandler::handleExitSight(const EvVirtualButton* event)
{
    switch (event->type) {
    case 2:
        Application::GetInstance()->controlManager->exitSniping(true, false);
        break;
    }
}
