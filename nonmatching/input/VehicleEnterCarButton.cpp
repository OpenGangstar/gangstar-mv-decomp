// Reconstructed from Miami retail assembly.
// The enter-car button asks the vehicle to release the player through its
// exit points (first with the preferred side, then the other); if neither
// works the driver is teleported to the nearest sidewalk triangle.
// Driving vehicles also stop side missions and only let boats be left in
// water.

struct EvVirtualButton {
    unsigned char unobserved0[8];
    int state;  // +8
};

class SideMissionManager {
public:
    static void stop(bool cancel);
};

class CameraManager {
public:
    static CameraManager* getInstance();
    void updateUpVector(float blend);
};

class PhysicAttributes {
public:
    static const unsigned short MATERIAL_TYPE_SIDEWALK;
};

struct ExitInfo;

class Character {
public:
    virtual void unknownCharacterSlot0();
    virtual void unknownCharacterSlot1();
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
    virtual ExitInfo* getExitInfo();  // slot 31 (+124)
    void teleportToNearestTriangle(unsigned short material);
};

class PlayerPrimary {
public:
    virtual void unknownPlayerSlot0();
};

class Player : public PlayerPrimary, public Character {
public:
    static Player* s_player;
    void stopDriving(bool preferredSide);
};

class Vehicle {
public:
    virtual void unknownVehicleSlot0();
    virtual void unknownVehicleSlot1();
    virtual void unknownVehicleSlot2();
    virtual void unknownVehicleSlot3();
    virtual void unknownVehicleSlot4();
    virtual void unknownVehicleSlot5();
    virtual void unknownVehicleSlot6();
    virtual void unknownVehicleSlot7();
    virtual void unknownVehicleSlot8();
    virtual void unknownVehicleSlot9();
    virtual void unknownVehicleSlot10();
    virtual void unknownVehicleSlot11();
    virtual void unknownVehicleSlot12();
    virtual void unknownVehicleSlot13();
    virtual void unknownVehicleSlot14();
    virtual void unknownVehicleSlot15();
    virtual void unknownVehicleSlot16();
    virtual void unknownVehicleSlot17();
    virtual void unknownVehicleSlot18();
    virtual void unknownVehicleSlot19();
    virtual void unknownVehicleSlot20();
    virtual void unknownVehicleSlot21();
    virtual void unknownVehicleSlot22();
    virtual void unknownVehicleSlot23();
    virtual void unknownVehicleSlot24();
    virtual void unknownVehicleSlot25();
    virtual void unknownVehicleSlot26();
    virtual void unknownVehicleSlot27();
    virtual void unknownVehicleSlot28();
    virtual void unknownVehicleSlot29();
    virtual void unknownVehicleSlot30();
    virtual void unknownVehicleSlot31();
    virtual void unknownVehicleSlot32();
    virtual void unknownVehicleSlot33();
    virtual void unknownVehicleSlot34();
    virtual void unknownVehicleSlot35();
    virtual void unknownVehicleSlot36();
    virtual void unknownVehicleSlot37();
    virtual void unknownVehicleSlot38();
    virtual void unknownVehicleSlot39();
    virtual void unknownVehicleSlot40();
    virtual void unknownVehicleSlot41();
    virtual void unknownVehicleSlot42();
    virtual void unknownVehicleSlot43();
    virtual void unknownVehicleSlot44();
    virtual void unknownVehicleSlot45();
    virtual void unknownVehicleSlot46();
    virtual void unknownVehicleSlot47();
    virtual void unknownVehicleSlot48();
    virtual void unknownVehicleSlot49();
    virtual void unknownVehicleSlot50();
    virtual void unknownVehicleSlot51();
    virtual void unknownVehicleSlot52();
    virtual void unknownVehicleSlot53();
    virtual void unknownVehicleSlot54();
    virtual void unknownVehicleSlot55();
    virtual void unknownVehicleSlot56();
    virtual void unknownVehicleSlot57();
    virtual void unknownVehicleSlot58();
    virtual void unknownVehicleSlot59();
    virtual void unknownVehicleSlot60();
    virtual void unknownVehicleSlot61();
    virtual void unknownVehicleSlot62();
    virtual void unknownVehicleSlot63();
    virtual void unknownVehicleSlot64();
    virtual void unknownVehicleSlot65();
    virtual void unknownVehicleSlot66();
    virtual void unknownVehicleSlot67();
    virtual void unknownVehicleSlot68();
    virtual void unknownVehicleSlot69();
    virtual void unknownVehicleSlot70();
    virtual void unknownVehicleSlot71();
    virtual void unknownVehicleSlot72();
    virtual void unknownVehicleSlot73();
    virtual void unknownVehicleSlot74();
    virtual bool releaseOccupant(bool preferredSide, ExitInfo* exit);  // slot 75 (+300)
    bool isInWater() const;

    unsigned char unobserved4[0x224 - 4];
    bool isBoat;  // +0x224
    unsigned char unobserved225[0x280 - 0x225];
    Character* driver;  // +0x280
};

class DrivingControlHandler {
public:
    void handleEnterCarButton(const EvVirtualButton* button);

    void* vtable;
    Vehicle* m_target;  // +4
};

class FlyingControlHandler {
public:
    void handleEnterCarButton(const EvVirtualButton* button);

    void* vtable;
    Vehicle* m_target;  // +4
};

void DrivingControlHandler::handleEnterCarButton(const EvVirtualButton* button)
{
    if (button->state != 2)
        return;
    SideMissionManager::stop(true);
    if (m_target->isBoat && !m_target->isInWater())
        return;
    if (m_target->releaseOccupant(true, Player::s_player->getExitInfo())) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(true);
    } else if (m_target->releaseOccupant(false, Player::s_player->getExitInfo())) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(false);
    } else {
        m_target->driver->teleportToNearestTriangle(PhysicAttributes::MATERIAL_TYPE_SIDEWALK);
    }
}

void FlyingControlHandler::handleEnterCarButton(const EvVirtualButton* button)
{
    if (button->state != 2)
        return;
    if (m_target->releaseOccupant(true, Player::s_player->getExitInfo())) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(true);
    } else if (m_target->releaseOccupant(false, Player::s_player->getExitInfo())) {
        CameraManager::getInstance()->updateUpVector(0.0f);
        Player::s_player->stopDriving(false);
    } else {
        m_target->driver->teleportToNearestTriangle(PhysicAttributes::MATERIAL_TYPE_SIDEWALK);
    }
}
