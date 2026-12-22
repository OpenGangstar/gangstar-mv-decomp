// Reconstructed from Miami retail assembly.
// Driving and flying control handlers forward stick, wheel and weapon
// events to Player::s_player. Player has a secondary polymorphic base at
// +4 whose virtual slots 56-58 take the vehicle steering input.

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int state;  // +8; 2 = pressed
};

struct EvLeftRightStickMove {
    unsigned char unobserved0[8];
    bool released;  // +8
    float value;    // +12
};

struct EvWheelTurn {
    unsigned char unobserved0[8];
    bool released;  // +8
    float value;    // +12
};

struct EvUpDownStickMove {
    unsigned char unobserved0[8];
    bool down;    // +8
    float value;  // +12
};

struct EvStickMove {
    unsigned char unobserved0[8];
    float angle;     // +8
    float strength;  // +12
};

class LevelObject {
public:
    static signed char s_type[];
    unsigned char unobserved0[36];
    unsigned char typeId;  // +36
};

class Helicopter : public LevelObject {
public:
    void tipRotorBlades(float angle, float strength);
};

class PlayerPrimary {
public:
    virtual void unknownPrimarySlot0();
    virtual void unknownPrimarySlot1();
    virtual void unknownPrimarySlot2();
    virtual void unknownPrimarySlot3();
    virtual void unknownPrimarySlot4();
    virtual void unknownPrimarySlot5();
    virtual void unknownPrimarySlot6();
    virtual void unknownPrimarySlot7();
    virtual void unknownPrimarySlot8();
    virtual void unknownPrimarySlot9();
    virtual void unknownPrimarySlot10();
    virtual void unknownPrimarySlot11();
    virtual void unknownPrimarySlot12();
    virtual void unknownPrimarySlot13();
    virtual void unknownPrimarySlot14();
    virtual void unknownPrimarySlot15();
    virtual void unknownPrimarySlot16();
    virtual LevelObject* getVehicle();  // slot 17 (+68)
};

class PlayerControl {
public:
    virtual void unknownControlSlot0();
    virtual void unknownControlSlot1();
    virtual void unknownControlSlot2();
    virtual void unknownControlSlot3();
    virtual void unknownControlSlot4();
    virtual void unknownControlSlot5();
    virtual void unknownControlSlot6();
    virtual void unknownControlSlot7();
    virtual void unknownControlSlot8();
    virtual void unknownControlSlot9();
    virtual void unknownControlSlot10();
    virtual void unknownControlSlot11();
    virtual void unknownControlSlot12();
    virtual void unknownControlSlot13();
    virtual void unknownControlSlot14();
    virtual void unknownControlSlot15();
    virtual void unknownControlSlot16();
    virtual void unknownControlSlot17();
    virtual void unknownControlSlot18();
    virtual void unknownControlSlot19();
    virtual void unknownControlSlot20();
    virtual void unknownControlSlot21();
    virtual void unknownControlSlot22();
    virtual void unknownControlSlot23();
    virtual void unknownControlSlot24();
    virtual void unknownControlSlot25();
    virtual void unknownControlSlot26();
    virtual void unknownControlSlot27();
    virtual void unknownControlSlot28();
    virtual void unknownControlSlot29();
    virtual void unknownControlSlot30();
    virtual void unknownControlSlot31();
    virtual void unknownControlSlot32();
    virtual void unknownControlSlot33();
    virtual void unknownControlSlot34();
    virtual void unknownControlSlot35();
    virtual void unknownControlSlot36();
    virtual void unknownControlSlot37();
    virtual void unknownControlSlot38();
    virtual void unknownControlSlot39();
    virtual void unknownControlSlot40();
    virtual void unknownControlSlot41();
    virtual void unknownControlSlot42();
    virtual void unknownControlSlot43();
    virtual void unknownControlSlot44();
    virtual void unknownControlSlot45();
    virtual void unknownControlSlot46();
    virtual void unknownControlSlot47();
    virtual void unknownControlSlot48();
    virtual void unknownControlSlot49();
    virtual void unknownControlSlot50();
    virtual void unknownControlSlot51();
    virtual void unknownControlSlot52();
    virtual void unknownControlSlot53();
    virtual void unknownControlSlot54();
    virtual void unknownControlSlot55();
    virtual void accelerate(float value);           // slot 56 (+224)
    virtual void brake(float value);                // slot 57 (+228)
    virtual void steer(bool released, float value); // slot 58 (+232)
};

class Player : public PlayerPrimary, public PlayerControl {
public:
    static Player* s_player;
    void switchWeapon(int direction, bool immediate);
};

class DrivingControlHandler {
public:
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);
    void handleLeftRightStickMove(const EvLeftRightStickMove* event);
    void handleWheelTurn(const EvWheelTurn* event);
    void handleUpDownStickMove(const EvUpDownStickMove* event);
};

class FlyingControlHandler {
public:
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);
    void handleLeftRightStickMove(const EvLeftRightStickMove* event);
    void handleWheelTurn(const EvWheelTurn* event);
    void handleUpDownStickMove(const EvUpDownStickMove* event);
    void handleStickMove(const EvStickMove* event);
};

class OnFootControlHandler {
public:
    void handleSwitchWeaponButton(const EvVirtualButton* button, int direction);
};

void DrivingControlHandler::handleSwitchWeaponButton(const EvVirtualButton* button, int direction)
{
    switch (button->state) {
    case 2:
        Player::s_player->switchWeapon(direction, true);
        break;
    }
}

void FlyingControlHandler::handleSwitchWeaponButton(const EvVirtualButton* button, int direction)
{
    switch (button->state) {
    case 2:
        Player::s_player->switchWeapon(direction, true);
        break;
    }
}

void OnFootControlHandler::handleSwitchWeaponButton(const EvVirtualButton* button, int direction)
{
    switch (button->state) {
    case 2:
        Player::s_player->switchWeapon(direction, true);
        break;
    }
}

void DrivingControlHandler::handleLeftRightStickMove(const EvLeftRightStickMove* event)
{
    Player::s_player->steer(event->released, event->value);
}

void DrivingControlHandler::handleWheelTurn(const EvWheelTurn* event)
{
    Player::s_player->steer(event->released, event->value);
}

void DrivingControlHandler::handleUpDownStickMove(const EvUpDownStickMove* event)
{
    if (event->down)
        Player::s_player->accelerate(event->value);
    else
        Player::s_player->brake(event->value);
}

void FlyingControlHandler::handleLeftRightStickMove(const EvLeftRightStickMove* event)
{
    Player::s_player->steer(event->released, event->value);
}

void FlyingControlHandler::handleWheelTurn(const EvWheelTurn* event)
{
    Player::s_player->steer(event->released, event->value);
}

void FlyingControlHandler::handleUpDownStickMove(const EvUpDownStickMove* event)
{
    if (event->down)
        Player::s_player->accelerate(event->value);
    else
        Player::s_player->brake(event->value);
}

void FlyingControlHandler::handleStickMove(const EvStickMove* event)
{
    LevelObject* vehicle = Player::s_player->getVehicle();
    if (LevelObject::s_type[vehicle->typeId] == 6)
        static_cast<Helicopter*>(vehicle)->tipRotorBlades(event->angle, event->strength);
}
