// Adapted from pinned WCH TaxiSideMission.cpp at
// 69988911f45f44aa0abe5305ed57be7161e1d984; MIT notice in src/game/missions/WCH-LICENSE.txt.
// Miami runs scripts 79/78 around the pickup instead of WCH's fade, puts the
// passenger back into the car with setVehicle + initAsPassenger, and keeps
// two status bytes (+0x1c cleared once in range, +0x28 set on entry). Names
// describe observed use only.
#define VSLOT(n) virtual void slot##n();
#define VSLOT10(n) VSLOT(n##0) VSLOT(n##1) VSLOT(n##2) VSLOT(n##3) VSLOT(n##4) \
    VSLOT(n##5) VSLOT(n##6) VSLOT(n##7) VSLOT(n##8) VSLOT(n##9)

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
    vector3d() {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
}
}

typedef glitch::core::vector3d<float> Vec3;

class Vehicle {
public:
    void immobilize();
    void mobilize();

    unsigned char pad[0x3fb];
    bool immobilized;
};

class Script {
public:
    enum eType { TYPE_0 };
    void run();
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    Script* getScript(int id, Script::eType type) const;
};

class PhysicAttributes {
public:
    static unsigned short MATERIAL_TYPE_SIDEWALK;
};

class Player {
public:
    static Player* s_player;

    VSLOT10(0) VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16)
    virtual Vehicle* getVehicle(); // vtable +0x44
};

class Character {
public:
    VSLOT10(0) VSLOT10(1) VSLOT10(2) VSLOT10(3) VSLOT10(4) VSLOT10(5)
    VSLOT(60) VSLOT(61) VSLOT(62) VSLOT(63) VSLOT(64) VSLOT(65)
    virtual void setVehicle(Vehicle* vehicle); // vtable +0x108

    void initAsPassenger();
};

class Checkpoint {
public:
    VSLOT10(0) VSLOT(10) VSLOT(11) VSLOT(12) VSLOT(13) VSLOT(14) VSLOT(15) VSLOT(16)
    VSLOT(17) VSLOT(18) VSLOT(19) VSLOT(20) VSLOT(21) VSLOT(22)
    virtual Vec3 GetPosition() const; // vtable +0x5c
};

class SideMission {
public:
    static bool isInCheckpointRange(Vec3 position, Checkpoint* checkpoint);
    static void removeCheckpoint(Checkpoint*& checkpoint);
    static void getRange(float& minimum, float& maximum, int difficulty, int a, int b, int c,
        int d);
    static Checkpoint* addCheckpoint(int type, Vec3 position, float minimum, float maximum,
        unsigned short material, unsigned short& surface);
    static int calculateTime(Vec3 from, Vec3 to, int speed, int difficulty);
    static float calculateMoney(Vec3 from, Vec3 to, int rate, int difficulty);

    void* vtable;
    int unknown4;
    int difficulty;            // +0x8
    unsigned char pad0c[0x18 - 0xc];
    Character* passenger;      // +0x18
    bool waiting;              // +0x1c
    unsigned char pad1d[0x20 - 0x1d];
    Checkpoint* checkpoint;    // +0x20
    int pickupDelay;           // +0x24
    bool picking;              // +0x28
};

class TaxiSideMission : public SideMission {
public:
    bool pickUp(Vec3 position, int& time, float& money, int elapsed);
};

bool TaxiSideMission::pickUp(Vec3 position, int& time, float& money, int elapsed)
{
    picking = true;
    if (!isInCheckpointRange(position, checkpoint) && pickupDelay <= 0)
        return false;
    waiting = false;

    if (Player::s_player->getVehicle()->immobilized) {
        pickupDelay -= elapsed;
        if (__builtin_expect(pickupDelay <= 0, 0)) {
            ScriptManager::getInstance()->getScript(78, Script::TYPE_0)->run();
            Player::s_player->getVehicle()->mobilize();
            passenger->setVehicle(Player::s_player->getVehicle());
            passenger->initAsPassenger();
            return true;
        }
    } else {
        ScriptManager::getInstance()->getScript(79, Script::TYPE_0)->run();
        Player::s_player->getVehicle()->immobilize();
        pickupDelay = 300;
        removeCheckpoint(checkpoint);

        float minimum, maximum;
        getRange(minimum, maximum, difficulty, 300, 400, 600, 700);
        unsigned short surface;
        checkpoint = addCheckpoint(44, position, minimum, maximum,
            PhysicAttributes::MATERIAL_TYPE_SIDEWALK, surface);
        int bonusTime = calculateTime(position, checkpoint->GetPosition(), 80, difficulty);
        float bonusMoney = calculateMoney(position, checkpoint->GetPosition(), 100, difficulty);
        time += bonusTime;
        money += bonusMoney;
    }
    return false;
}
